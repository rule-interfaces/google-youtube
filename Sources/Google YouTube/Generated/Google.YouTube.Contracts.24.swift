import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Google.YouTube.API.LiveChat {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Moderators: Moderators.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.LiveChat.Moderators.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatModeratorListResponse
            func create(
                _ query: Google.YouTube.API.LiveChat.Moderators.Request.CreateQuery,
                _ request: Google.YouTube.API.LiveChat.Moderators.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatModerator
            func delete(_ query: Google.YouTube.API.LiveChat.Moderators.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension Google.YouTube.API.LiveChat.Moderators: HTTP.Interface {}

extension Google.YouTube.API.LiveChat.Moderators.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/liveChat/moderators"
        HTTP.Query.form(Google.YouTube.API.LiveChat.Moderators.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.LiveChat.Moderators.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/liveChat/moderators"
        HTTP.Query.form(Google.YouTube.API.LiveChat.Moderators.Request.CreateQuery.self)
        HTTP.Body.json(Google.YouTube.API.LiveChat.Moderators.Request.Create.self)
    }
}

extension Google.YouTube.API.LiveChat.Moderators.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/liveChat/moderators"
        HTTP.Query.form(Google.YouTube.API.LiveChat.Moderators.Request.DeleteQuery.self)
    }
}

extension Google.YouTube.API.LiveChat.Moderators {
    public enum Request {}
}

extension Google.YouTube.API.LiveChat.Moderators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("liveChatId")
        public var liveChatId: String
        public var part: [String]
        @Named("maxResults")
        public var maxResults: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(liveChatId: String, part: [String], maxResults: Int64? = nil, pageToken: String? = nil) {
            self.liveChatId = liveChatId
            self.part = part
            self.maxResults = maxResults
            self.pageToken = pageToken
        }
    }
}

extension Google.YouTube.API.LiveChat.Moderators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]

        public init(part: [String]) {
            self.part = part
        }
    }
}

extension Google.YouTube.API.LiveChat.Moderators.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.LiveChatModeratorSnippet?

        public init(etag: String? = nil, id: String? = nil, kind: String? = nil, snippet: Google.YouTube.LiveChatModeratorSnippet? = nil) {
            self.etag = etag
            self.id = id
            self.kind = kind
            self.snippet = snippet
        }
    }
}

extension Google.YouTube.API.LiveChat.Moderators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
