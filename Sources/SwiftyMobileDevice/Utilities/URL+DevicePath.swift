import Foundation

extension URL {
    /// Calls `body` with this path as the device sees it. Device paths are POSIX;
    /// on Windows the file system representation would turn them into `\PublicStaging`.
    func withDevicePath<Result>(_ body: (UnsafePointer<CChar>?) throws -> Result) rethrows -> Result {
        #if os(Windows)
        try path.withCString { try body($0) }
        #else
        try withUnsafeFileSystemRepresentation(body)
        #endif
    }
}
