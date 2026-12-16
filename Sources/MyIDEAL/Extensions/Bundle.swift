import Foundation

extension Bundle {
    #if SWIFT_PACKAGE
        static let assets: Bundle = .module

        static let animations: Bundle = .module
    #else
        static let assets: Bundle = findBundle("MyIDEALAssets") ?? current

        static let animations: Bundle = findBundle("MyIDEALAnimations") ?? current

        private static var current: Bundle {
            final class DummyClass {}
            return Bundle(for: DummyClass.self)
        }

        private static func findBundle(_ name: String) -> Bundle? {
            for base in [current, .main] {
                if let url = base.url(forResource: name, withExtension: "bundle") {
                    return Bundle(url: url)
                }
            }
            return nil
        }
    #endif
}
