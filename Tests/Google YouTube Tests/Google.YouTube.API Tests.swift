import Byte
import Cardinal
import Coder
import Google_Identity
import Google_Identity_Test_Support
import Google_YouTube
import Google_YouTube_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_3986
import IETF_RFC_5646
import IETF_RFC_6750
import IETF_RFC_9110
import Interface
import Interface_Test_Support
import Operation_Walk
import Testing

@Suite
struct `Google.YouTube.API Tests` {}

extension `Google.YouTube.API Tests` {
    static var access: IETF.RFC.`6750`.Bearer {
        get throws(IETF.RFC.`6750`.Bearer.Error) {
            try IETF.RFC.`6750`.Bearer(token: Google.YouTube.Holding.access)
        }
    }

    static let video = "video-1"

    static func holding() -> Google.YouTube.Holding {
        Google.YouTube.Holding(videos: [.invented(1)], threads: ([1, 2, 3, 4, 5] as [Cardinal]).map { .invented($0, on: video) })
    }
}

extension `Google.YouTube.API Tests` {
    typealias Test = `Google.YouTube.API Tests`

    @Test
    func `a token is asked for with the grant as a form`() throws {
        let call = Google.Identity.Tokens.Call.create(.refresh("kept", credential: .invented))
        let request = try Google.Identity.Tokens.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/token")
        #expect(text(request.content) == "grant_type=refresh_token&refresh_token=kept&client_id=client-invented&client_secret=secret-invented")
        #expect(try Google.YouTube.API.Laws.reads(call))
    }

    @Test
    func `a code is exchanged with the address it was sent back to`() throws {
        let back = IETF.RFC.`3986`.URI(unchecked: "https://site.example/back")
        let call = Google.Identity.Tokens.Call.create(.code("c 1", redirect: back, credential: .invented))
        let request = try Google.Identity.Tokens.router.request(for: call)

        #expect(
            text(request.content)
                == "grant_type=authorization_code&code=c+1&redirect_uri=https%3A%2F%2Fsite.example%2Fback"
                + "&client_id=client-invented&client_secret=secret-invented"
        )
        #expect(try Google.YouTube.API.Laws.reads(call))
    }

    @Test
    func `the account's channel is asked for as mine`() throws {
        let call = Google.YouTube.API.Call.channels(.list(.init(part: ["snippet"], mine: true)))
        let request = try Google.YouTube.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/youtube/v3/channels?part=snippet&mine=true")
        #expect(try Google.YouTube.API.Laws.reads(call))
    }

    @Test
    func `a video is asked by its id for its status`() throws {
        let call = Google.YouTube.API.Call.videos(.list(.init(part: ["status"], id: ["abc"])))
        let request = try Google.YouTube.API.router.request(for: call)

        #expect(request.target.reference == "/youtube/v3/videos?part=status&id=abc")
        #expect(try Google.YouTube.API.Laws.reads(call))
    }

    @Test
    func `making a video public replaces its whole status`() throws {
        let call = Google.YouTube.API.Call.videos(.replace(.init(part: ["status"]), .public("abc")))
        let request = try Google.YouTube.API.router.request(for: call)

        #expect(request.method == .put)
        #expect(request.target.reference == "/youtube/v3/videos?part=status")
        let body = text(request.content)
        #expect(body.contains(#""id":"abc""#))
        #expect(body.contains(#""privacyStatus":"public""#))
        #expect(body.contains(#""selfDeclaredMadeForKids":false"#))
        #expect(body.contains(#""embeddable":true"#))
        #expect(try Google.YouTube.API.Laws.reads(call))
    }

    @Test
    func `an upload starts private with its size and type`() throws {
        let call = try Google.YouTube.Uploads.Call.start(.init(title: "T", description: "D"), size: 5, type: "video/mp4", access: Test.access)
        let request = try Google.YouTube.Uploads.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/upload/youtube/v3/videos?uploadType=resumable&part=snippet,status")
        let body = text(request.content)
        #expect(body.contains(#""title":"T""#))
        #expect(body.contains(#""description":"D""#))
        #expect(body.contains(#""categoryId":"27""#))
        #expect(body.contains(#""privacyStatus":"private""#))
        #expect(body.contains(#""selfDeclaredMadeForKids":false"#))
        #expect(body.contains(#""embeddable":true"#))
        #expect(request.headers[Google.YouTube.Upload.length].first?.text == "5")
        #expect(request.headers[Google.YouTube.Upload.type].first?.text == "video/mp4")
        #expect(request.headers[.authorization].first?.text == "Bearer access-invented")
        #expect(try Google.YouTube.API.Laws.reads(call))
    }

    @Test
    func `a part is put at the upload's address with its range`() throws {
        let upload = Google.YouTube.Upload(address: IETF.RFC.`3986`.URI(unchecked: "https://www.googleapis.com/upload/youtube/v3/videos?upload_id=7"))
        let call = Google.YouTube.Uploads.Call.send(upload, range: .init(3, count: 2, of: 5), bytes: bytes(2))
        let request = try Google.YouTube.Uploads.router.request(for: call)

        #expect(request.method == .put)
        #expect(request.target.reference == "https://www.googleapis.com/upload/youtube/v3/videos?upload_id=7")
        #expect(request.headers[Google.YouTube.Upload.Range.field].first?.text == "bytes 3-4/5")
        #expect(request.content == bytes(2))
        #expect(try Google.YouTube.API.Laws.reads(call))
        #expect(try Google.YouTube.API.Laws.reads(.send(upload, range: .status(size: 5), bytes: [])))
    }

    @Test
    func `a thumbnail is posted as bytes to the upload address for the video`() throws {
        let call = Google.YouTube.API.Call.thumbnails(.set(.upload(.create(.init(videoId: "abc"), bytes(4)))))
        let request = try Google.YouTube.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/upload/youtube/v3/thumbnails/set?uploadType=media&videoId=abc")
        #expect(request.headers[.contentType].first?.text == "application/octet-stream")
        #expect(request.content == bytes(4))
        #expect(try Google.YouTube.API.Laws.reads(call))
    }

    @Test
    func `a page of comments names the video and the page`() throws {
        let call = Google.YouTube.API.Call.commentThreads(.list(.init(part: ["snippet", "replies"], maxResults: 100, order: .relevance, pageToken: "more", textFormat: .plainText, videoId: "abc")))
        let request = try Google.YouTube.API.router.request(for: call)

        #expect(
            request.target.reference
                == "/youtube/v3/commentThreads?part=snippet&part=replies&maxResults=100&order=relevance&pageToken=more&textFormat=plainText&videoId=abc"
        )
        #expect(try Google.YouTube.API.Laws.reads(call))
    }

    @Test
    func `a call's address resolves its reference against the origin that serves it`() throws {
        let comments = Google.YouTube.API.Call.commentThreads(.list(.init(part: ["snippet"], videoId: "abc")))

        #expect(try Google.YouTube.API.address(of: comments).value == "https://www.googleapis.com/youtube/v3/commentThreads?part=snippet&videoId=abc")
        #expect(Google.YouTube.origin(serving: "/token").value == "https://oauth2.googleapis.com")
    }

    @Test
    func `a count is a string in the description, as YouTube writes it`() throws {
        let statistics = try Google.YouTube.VideoStatistics.coder.parse(json: .object([("viewCount", .string("18446744073709551615"))]))
        #expect(statistics.viewCount?.text == "18446744073709551615")
        #expect(statistics.viewCount?.value == UInt64.max)
    }

    @Test
    func `the consent address asks for a refresh token and carries the state`() throws {
        let consent = Google.YouTube.consent(.invented, redirect: IETF.RFC.`3986`.URI(unchecked: "https://site.example/back"), state: "s 1")

        #expect(
            try consent.address.value
                == "https://accounts.google.com/o/oauth2/v2/auth?client_id=client-invented"
                + "&redirect_uri=https%3A%2F%2Fsite.example%2Fback&response_type=code"
                + "&scope=https%3A%2F%2Fwww.googleapis.com%2Fauth%2Fyoutube.force-ssl"
                + "&access_type=offline&prompt=consent&include_granted_scopes=false&state=s+1"
        )
    }

    @Test
    func `a refusal reads either of Google's errors`() throws {
        let oauth = HTTP.Router.Response(
            status: .badRequest,
            headers: [],
            content: [Byte](utf8: #"{"error":"invalid_grant","error_description":"Token has been expired or revoked."}"#)
        )
        let data = HTTP.Router.Response(
            status: .forbidden,
            headers: [],
            content: [Byte](utf8: #"{"error":{"code":403,"message":"Quota.","errors":[{"reason":"quotaExceeded"}]}}"#)
        )
        var first = oauth
        var second = data

        #expect(try Google.YouTube.Failure.refusal.parse(&first) == .refused(.init(reason: "invalid_grant", message: "Token has been expired or revoked."), .badRequest))
        #expect(try Google.YouTube.Failure.refusal.parse(&second) == .refused(.init(reason: "quotaExceeded", message: "Quota."), .forbidden))
    }

    @Test(arguments: [
        ("https://www.youtube.com/watch?v=abc&t=3", "abc"),
        ("https://youtu.be/abc?si=x", "abc"),
        ("https://www.youtube.com/shorts/abc", "abc"),
        ("https://www.youtube.com/live/abc", "abc"),
    ])
    func `a video's id is found in each form of its address`(address: String, id: String) throws {
        #expect(Google.YouTube.Video.id(in: try IETF.RFC.`3986`.URI(address)) == id)
    }

    @Test
    func `a video created in a language names it for the text and the sound`() throws {
        let create = Google.YouTube.API.Videos.Request.Create(title: "T", description: "D", language: try IETF.RFC.`5646`.Tag("de"))

        #expect(create.snippet?.defaultLanguage == "de")
        #expect(create.snippet?.defaultAudioLanguage == "de")
    }

    @Test
    func `an ended upload is answered with its video, and the answer reads back`() throws {
        let done = Google.YouTube.Upload.Progress.done(.invented(1))
        var response = HTTP.Router.Response(status: .ok)
        try Google.YouTube.Upload.Progress.reply.serialize(done, into: &response)

        #expect(try Google.YouTube.Upload.Progress.reply.parse(&response) == done)
    }

    @Test
    func `another site has no video`() throws {
        #expect(Google.YouTube.Video.id(in: try IETF.RFC.`3986`.URI("https://example.com/watch?v=abc")) == nil)
    }

    @Test
    func `a thread gives its comment and replies, and which the channel wrote`() {
        let thread = Google.YouTube.CommentThread.invented(1, on: "abc")

        #expect(thread.comments.map(\.id) == ["thread-1", "thread-1.reply"])
        #expect(thread.comments.map(thread.channel(of:)) == [.other, .owner])
    }
}

extension `Google.YouTube.API Tests` {
    static func api(_ held: Google.YouTube.Holding) -> Google.YouTube.API {
        Google.YouTube.API(sending: Google.YouTube.API.served(.holding(held)))
    }

    @Test
    func `the root built over the served fake answers each call as the implementation does`() async throws {
        let youtube = Self.api(Test.holding())

        #expect(try await youtube.channels.list(.init(part: ["snippet"], mine: true)).items == [.invented])
        #expect(try await youtube.videos.list(.init(part: ["status"], id: [Test.video])).items == [.invented(1)])
        #expect(try await youtube.videos.replace(.init(part: ["status"]), .public(Test.video)).status?.privacyStatus == .public)
        await #expect(throws: Google.YouTube.Failure.refused(.init(reason: "videoNotFound", message: "The video was not found."), .notFound)) {
            try await youtube.videos.replace(.init(part: ["status"]), .public("gone"))
        }
    }

    @Test
    func `a token is refused as Google refuses it`() async throws {
        let held = Test.holding()
        let tokens = Google.Identity.Tokens.holding(held)

        _ = try #require(try await tokens.create(.refresh(held.refresh, credential: .invented)).bearer)
        await #expect(throws: Google.Identity.Failure.refused(.init(reason: "invalid_grant", message: "Token has been expired or revoked."), .badRequest)) {
            try await tokens.create(.refresh("gone", credential: .invented))
        }
    }

    @Test
    func `an upload goes in parts and ends with the video`() async throws {
        let uploads = Google.YouTube.Uploads.holding(Test.holding())

        let upload = try await uploads.start(.init(title: "T", description: "D"), size: 5, type: "video/mp4", access: Test.access)
        #expect(try await uploads.send(upload, range: .status(size: 5), bytes: []) == .received(0))
        #expect(try await uploads.send(upload, range: .init(0, count: 3, of: 5), bytes: bytes(3)) == .received(3))
        #expect(try await uploads.send(upload, range: .status(size: 5), bytes: []) == .received(3))
        let done = try await uploads.send(upload, range: .init(3, count: 2, of: 5), bytes: bytes(2, from: 3))
        guard case .done(let video) = done else {
            Issue.record("the last part gave \(done)")
            return
        }
        let id = try #require(video.id)
        #expect(video.status?.privacyStatus == .private)
        #expect(Google.YouTube.Video.address(of: id).value == "https://youtu.be/\(id)")
    }

    @Test
    func `a thumbnail is set on a video, and refused for a channel without custom thumbnails`() async throws {
        let held = Test.holding()
        let youtube = Self.api(held)
        let query = Google.YouTube.API.Thumbnails.Set.Upload.Request.CreateQuery(videoId: Test.video)

        let set = try await youtube.thumbnails.set.upload.create(query, bytes(4))
        #expect(set.items?.first?.default?.width == 120)
        #expect(await held.thumbnails[Test.video] == bytes(4))
        await held.forbid()
        await #expect(throws: Google.YouTube.Failure.self) {
            try await youtube.thumbnails.set.upload.create(query, bytes(4))
        }
    }

    @Test
    func `the walk over the pages of comments reads every thread`() async throws {
        let youtube = Self.api(Test.holding())
        let limit = try #require(Operation.Walk.Limit(pages: 10, items: 100))
        let threads = try await Google.YouTube.API.CommentThreads.List.walk(
            on: youtube.commentThreads,
            from: .init(part: ["snippet"], maxResults: 2, videoId: Test.video),
            limit: limit
        )

        #expect(threads == ([1, 2, 3, 4, 5] as [Cardinal]).map { Google.YouTube.CommentThread.invented($0, on: Test.video) })
    }

    @Test
    func `a call sent through the answer equals the implementation called directly`() async throws {
        let youtube = Google.YouTube.API.holding(Test.holding())
        let videos = Interface.Path<Google.YouTube.API, Google.YouTube.API>.root.appending(Google.YouTube.API.Structure.videos.self)

        #expect(await Google.YouTube.API.Laws.answers(Google.YouTube.API.Videos.List.self, .init(.init(part: ["status"], id: [Test.video])), at: videos, as: youtube))
        #expect(await Google.YouTube.API.Laws.answers(Google.YouTube.API.Videos.Replace.self, .init(.init(part: ["status"]), .public("gone")), at: videos, as: youtube))
    }

    @Test
    func `a part of an upload sent through the answer equals the implementation called directly`() async throws {
        let uploads = Google.YouTube.Uploads.holding(Test.holding())
        let started = try await uploads.start(.init(title: "T", description: "D"), size: 5, type: "video/mp4", access: Test.access)
        let unknown = Google.YouTube.Upload(address: IETF.RFC.`3986`.URI(unchecked: "https://www.googleapis.com/upload/youtube/v3/videos?upload_id=unknown"))

        for upload in [started, unknown] {
            #expect(await Google.YouTube.Uploads.Laws.answers(Google.YouTube.Uploads.Send.self, .init(upload, range: .status(size: 5), bytes: []), as: uploads))
        }
    }

    @Test
    func `the recording double of the root records each call as the root's call`() async throws {
        let recording = Interface.Recording<Google.YouTube.API.Call>()
        let youtube = Google.YouTube.API(answering: Interface.Recorded(Google.YouTube.API.holding(Test.holding()), in: recording))

        _ = try await youtube.videos.list(.init(part: ["status"], id: [Test.video]))

        #expect(recording.calls == [.videos(.list(.init(part: ["status"], id: [Test.video])))])
    }

    @Test
    func `a delete of third party links with an empty list of parts is refused before it is sent`() async {
        let youtube = Google.YouTube.API(sending: { _ in
            Issue.record("YouTube was asked")
            return HTTP.Router.Response(status: .ok, content: [])
        })

        await #expect(throws: Google.YouTube.Failure.unreadable) {
            try await youtube.thirdPartyLinks.delete(.init(linkingToken: "token", type: .channelToStoreLink, part: []))
        }
    }
}
