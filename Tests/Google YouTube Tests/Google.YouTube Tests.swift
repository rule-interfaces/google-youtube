#if HTTPClient
    import Google_Identity_Test_Support
    import Google_YouTube
    import Google_YouTube_HTTP_Client
    import Google_Identity
    import Google_YouTube_Test_Support
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite
    struct `Google.YouTube Tests` {}

    extension `Google.YouTube Tests` {
        @Test
        func `the client sends a token call to OAuth's origin and every other call to the Data API's`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let held = Google.YouTube.Holding(videos: [.invented(1)])
            let api = Google.YouTube.API.served(.holding(held))
            let identity = Google.Identity.Tokens.holding(held)
            let session = Google.YouTube.Uploads.holding(held)
            let fake: @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response = { request in
                let reference = request.target.reference ?? ""
                if reference.hasSuffix("/token") { return await HTTP.answer(request, with: identity) }
                if reference.contains("uploadType=resumable") { return await HTTP.answer(request, with: session) }
                return await api(request)
            }
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await fake(request)
            }
            let tokens = Google.Identity.Tokens(over: Google.YouTube.client(over: network))
            let access = try #require(try await tokens.create(.refresh(held.refresh, credential: .invented)).bearer)
            let youtube = Google.YouTube.API(over: Google.YouTube.client(over: network, access: access))
            #expect(try await youtube.videos.list(.init(part: ["status"], id: ["video-1"])).items == [.invented(1)])
            let uploads = Google.YouTube.Uploads(over: Google.YouTube.client(over: network))
            let upload = try await uploads.start(.init(title: "T", description: "D"), size: 1, type: "video/mp4", access: access)
            _ = try await uploads.send(upload, range: .status(size: 1), bytes: [])
            let keyed = Google.YouTube.API(over: Google.YouTube.client(over: network, key: "key-1"))
            _ = try await keyed.videos.list(.init(part: ["status"], id: ["video-1"]))

            #expect(asked.withLock { $0.map { $0.headers[.authorization].first?.text } }[1] == "Bearer access-invented")
            let targets = asked.withLock { $0.map(\.target.reference) }
            #expect(
                targets == [
                    "https://oauth2.googleapis.com/token",
                    "https://www.googleapis.com/youtube/v3/videos?part=status&id=video-1",
                    "https://www.googleapis.com/upload/youtube/v3/videos?uploadType=resumable&part=snippet,status",
                    "https://www.googleapis.com/upload/youtube/v3/videos?uploadType=resumable&upload_id=1",
                    "https://www.googleapis.com/youtube/v3/videos?part=status&id=video-1&key=key-1",
                ]
            )
        }
    }
#endif
