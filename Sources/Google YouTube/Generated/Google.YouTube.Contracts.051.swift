import Coder_Macros
public import Form
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleYouTubeContracts.API.LiveChat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Moderators: Moderators.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GoogleYouTubeContracts.API.LiveChat.Moderators.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatModeratorListResponse
            func create(
                _ query: GoogleYouTubeContracts.API.LiveChat.Moderators.Request.CreateQuery,
                _ request: GoogleYouTubeContracts.API.LiveChat.Moderators.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatModerator
            func delete(_ query: GoogleYouTubeContracts.API.LiveChat.Moderators.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Moderators: HTTP.Interface {}

extension GoogleYouTubeContracts.API.LiveChat.Moderators.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/liveChat/moderators"
        HTTP.Query.form(GoogleYouTubeContracts.API.LiveChat.Moderators.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Moderators.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/liveChat/moderators"
        HTTP.Query.form(GoogleYouTubeContracts.API.LiveChat.Moderators.Request.CreateQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.LiveChat.Moderators.Request.Create.self)
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Moderators.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/liveChat/moderators"
        HTTP.Query.form(GoogleYouTubeContracts.API.LiveChat.Moderators.Request.DeleteQuery.self)
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Moderators {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.LiveChat.Moderators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("liveChatId")
        public var liveChatId: String
        public var part: [String]
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(liveChatId: String, part: [String], maxResults: UInt32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.liveChatId = liveChatId
            self.part = part
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Moderators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        public var fields: String?

        public init(part: [String], fields: String? = nil) {
            self.part = part
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Moderators.Request {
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

extension GoogleYouTubeContracts.API.LiveChat.Moderators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
