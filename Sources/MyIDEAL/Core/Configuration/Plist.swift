import Foundation

struct Plist {
    static let shared = Plist()
    var site: String?
    var isTest: Bool?

    private init() {
        let path = Bundle.main.path(forResource: "MyIDEAL", ofType: "plist")
        if let path {
            let properties = NSDictionary(contentsOfFile: path)!

            if let isTest = properties["isTest"] as? Bool {
                self.isTest = isTest
            } else {
                isTest = nil
            }

            if let site = properties["site"] as? String {
                self.site = site
            } else {
                site = nil
            }
        }
    }
}
