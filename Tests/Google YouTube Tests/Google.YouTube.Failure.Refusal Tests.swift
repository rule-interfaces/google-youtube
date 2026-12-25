import Byte
import Coder
import Google_YouTube
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_3986
import IETF_RFC_9110
import Testing

extension Google.YouTube.Failure.Refusal {
    @Suite
    struct Test {
        @Suite
        struct Unit {}

        @Suite
        struct `Edge Case` {}
    }
}

extension Google.YouTube.Failure.Refusal.Test.Unit {
    @Test
    func `a thread with no replies has only its comment`() {
        let comment = Google.YouTube.Comment(id: "c", snippet: .init(authorDisplayName: "Sam", textOriginal: "Hi"))
        let thread = Google.YouTube.CommentThread(snippet: .init(topLevelComment: comment))
        #expect(thread.comments == [comment])
    }

    @Test
    func `a thumbnail is at most 50 MiB and an upload is sent in steps of 256 KiB`() {
        #expect(Google.YouTube.API.Thumbnails.Set.Upload.largest == 52_428_800)
        #expect(Google.YouTube.Upload.step == 262_144)
    }

    @Test
    func `a request that did not reach the server or whose answer is unreadable says which`() {
        struct Offline: Swift.Error {}
        #expect(Google.YouTube.Failure.unreachable(Offline()) == .unreachable)
        #expect(Google.YouTube.Failure.unreadable(.malformed) == .unreadable)
    }
}

extension Google.YouTube.Failure.Refusal.Test.`Edge Case` {
    @Test
    func `an address with no path has no video`() throws {
        #expect(Google.YouTube.Video.id(in: try IETF.RFC.`3986`.URI("https://youtube.com")) == nil)
    }

    @Test(arguments: [
        #"{"error":"invalid_grant"}"#,
        #"{"error":{}}"#,
        #"{"error":{"errors":[{}]}}"#,
    ])
    func `an error body with no words still refuses with the status`(body: String) throws {
        var response = HTTP.Router.Response(status: .badRequest, content: body.utf8.map(Byte.init(bitPattern:)))
        let failure = try Google.YouTube.Failure.refusal.parse(&response)
        let reason = body.contains("invalid_grant") ? "invalid_grant" : ""
        #expect(failure == .refused(.init(reason: reason), .badRequest))
    }
}
