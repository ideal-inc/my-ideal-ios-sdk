import Foundation

@available(iOS 16.0, *)
enum API {
    static let host = getHost()
    static let version = "v1"

    private static let queryAllowed = CharacterSet.urlQueryAllowed.subtracting(CharacterSet(charactersIn: "&=+"))

    private static func fetchBase(
        method: HttpMethod,
        path: APIPath,
        parameters: [String: String?]? = nil,
        accessToken: String? = nil,
        requestBody: Encodable? = nil
    ) async throws -> (url: URL, data: Data, statusCode: Int) {
        guard let encodedPath = path.percentEncoded,
              var components = URLComponents(string: "\(host)/\(version)\(encodedPath)")
        else {
            throw FetchError.invalidPath
        }
        components.percentEncodedQueryItems = parameters?.compactMap { key, value in
            value.map { URLQueryItem(name: encodeQueryComponent(key), value: encodeQueryComponent($0)) }
        }
        guard let url = components.url else { throw FetchError.invalidPath }

        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = method.rawValue
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        if let accessToken {
            urlRequest.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        }

        if let requestBody {
            let encoder = JSONEncoder()
            encoder.keyEncodingStrategy = .convertToSnakeCase
            urlRequest.httpBody = try encoder.encode(requestBody)
        }

        let (data, urlResponse) = try await URLSession.shared.data(for: urlRequest)
        guard let httpUrlResponse = urlResponse as? HTTPURLResponse else { throw FetchError.unexpectedResponse }
        let statusCode = httpUrlResponse.statusCode

        return (url, data, statusCode)
    }

    private static func encodeQueryComponent(_ value: String) -> String {
        value.addingPercentEncoding(withAllowedCharacters: queryAllowed)!
    }

    static func fetch<ResponseBody: Decodable>(
        method: HttpMethod = .get,
        path: APIPath,
        parameters: [String: String?]? = nil,
        accessToken: String? = nil,
        requestBody: Encodable? = nil,
        responseBodyType: ResponseBody.Type
    ) async throws -> Response<ResponseBody> {
        let (url, data, statusCode) = try await fetchBase(
            method: method,
            path: path,
            parameters: parameters,
            accessToken: accessToken,
            requestBody: requestBody
        )
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase

        switch statusCode {
        case 204:
            return .noContent
        case 200 ... 299:
            let value = try decoder.decode(responseBodyType, from: data)
            return .ok(body: value)
        default:
            let value = try? decoder.decode(ErrorResponseBody.self, from: data)
            throw FetchError.serverError(
                method: method.rawValue,
                url: url.absoluteString,
                statusCode: statusCode,
                message: value?.message
            )
        }
    }

    static func fetch(
        method: HttpMethod = .get,
        path: APIPath,
        parameters: [String: String?]? = nil,
        accessToken: String? = nil,
        requestBody: Encodable? = nil
    ) async throws {
        let (url, data, statusCode) = try await fetchBase(
            method: method,
            path: path,
            parameters: parameters,
            accessToken: accessToken,
            requestBody: requestBody
        )

        switch statusCode {
        case 200 ... 299:
            return
        default:
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            let value = try? decoder.decode(ErrorResponseBody.self, from: data)
            throw FetchError.serverError(
                method: method.rawValue,
                url: url.absoluteString,
                statusCode: statusCode,
                message: value?.message
            )
        }
    }
}

@available(iOS 16.0, *)
extension API {
    enum HttpMethod: String {
        case get = "GET"
        case put = "PUT"
        case post = "POST"
        case delete = "DELETE"
    }

    enum Response<Body> {
        case noContent, ok(body: Body)
    }
}

/// API のパス。補間した値は 1 つのセグメントとしてパーセントエンコードする。
struct APIPath: ExpressibleByStringInterpolation {
    private static let segmentAllowed = CharacterSet.urlPathAllowed.subtracting(CharacterSet(charactersIn: "/"))

    /// 補間した値にパスを書き換え得る値（空文字・`.`・`..`）が含まれる場合は nil
    let percentEncoded: String?

    init(stringLiteral value: String) {
        percentEncoded = value
    }

    init(stringInterpolation: StringInterpolation) {
        percentEncoded = stringInterpolation.percentEncoded
    }

    struct StringInterpolation: StringInterpolationProtocol {
        fileprivate var percentEncoded: String? = ""

        init(literalCapacity _: Int, interpolationCount _: Int) {}

        mutating func appendLiteral(_ literal: String) {
            percentEncoded?.append(literal)
        }

        mutating func appendInterpolation(_ segment: String) {
            guard !["", ".", ".."].contains(segment),
                  let encoded = segment.addingPercentEncoding(withAllowedCharacters: APIPath.segmentAllowed)
            else {
                percentEncoded = nil
                return
            }
            percentEncoded?.append(encoded)
        }

        mutating func appendInterpolation(_ path: APIPath) {
            guard let encoded = path.percentEncoded else {
                percentEncoded = nil
                return
            }
            percentEncoded?.append(encoded)
        }
    }
}

@available(iOS 16.0, *)
extension API {
    static func getHost() -> String {
        if MyIDEALUtils.settings.isTest {
            "https://dev01.api.plugin.myideal.jp"
        } else {
            "https://api.plugin.myideal.jp"
        }
    }
}
