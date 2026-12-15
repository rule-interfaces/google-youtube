import Byte
import Coder
import Google_YouTube
import HTTP
import HTTP_Router
import IETF_RFC_9110
import Testing

@Suite
struct `Google.YouTube.Upload.Bytes Tests` {

    @Test
    func `the bytes of an upload are the body and read back as printed`() throws {
        let bytes = ([0, 1, 2, 255] as [UInt8]).map(Byte.init(bitPattern:))
        var request = HTTP.Router.Request(method: .put, target: .asterisk)
        try Google.YouTube.Upload.Bytes().serialize(bytes, into: &request)
        #expect(request.content == bytes)
        #expect(try Google.YouTube.Upload.Bytes().parse(&request) == bytes)
        #expect(request.content == nil)
    }
}
