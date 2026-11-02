// Unpacks the daily price file, which the daily run publishes gzipped
// (TECH-SPEC section 5 in loont-backend). The system zlib reads the gzip
// header and trailer itself.
import Foundation
import zlib

nonisolated enum Gzip {
    struct Failure: Error, CustomStringConvertible {
        var code: Int32
        var description: String { "the file is not a complete gzip stream (zlib \(code))" }
    }

    static func unpack(_ data: Data) throws -> Data {
        var stream = z_stream()
        // 15 window bits plus 16: expect a gzip header rather than a zlib one.
        var status = inflateInit2_(&stream, 15 + 16, zlibVersion(), Int32(MemoryLayout<z_stream>.size))
        guard status == Z_OK else { throw Failure(code: status) }
        defer { inflateEnd(&stream) }
        var output = Data()
        var buffer = [UInt8](repeating: 0, count: 256 * 1024)
        try data.withUnsafeBytes { (input: UnsafeRawBufferPointer) in
            stream.next_in = UnsafeMutablePointer(mutating: input.bindMemory(to: Bytef.self).baseAddress)
            stream.avail_in = uInt(input.count)
            repeat {
                let produced = buffer.withUnsafeMutableBufferPointer { out -> Int in
                    stream.next_out = out.baseAddress
                    stream.avail_out = uInt(out.count)
                    status = inflate(&stream, Z_NO_FLUSH)
                    return out.count - Int(stream.avail_out)
                }
                // A cut-off file ends in Z_BUF_ERROR: no input left before the end of the stream.
                guard status == Z_OK || status == Z_STREAM_END else { throw Failure(code: status) }
                output.append(buffer, count: produced)
            } while status != Z_STREAM_END
        }
        return output
    }
}
