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
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            var transition: Google.YouTube.API.LiveChat.Messages.Transition { get }
            var stream: Google.YouTube.API.LiveChat.Messages.Stream { get }
            func get(_ query: Google.YouTube.API.LiveChat.Messages.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatMessageListResponse
            func create(
                _ query: Google.YouTube.API.LiveChat.Messages.Request.CreateQuery,
                _ request: Google.YouTube.API.LiveChat.Messages.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatMessage
            func delete(_ query: Google.YouTube.API.LiveChat.Messages.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension Google.YouTube.API.LiveChat.Messages: HTTP.Interface {}

extension Google.YouTube.API.LiveChat.Messages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/liveChat/messages"
        HTTP.Query.form(Google.YouTube.API.LiveChat.Messages.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.LiveChat.Messages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/liveChat/messages"
        HTTP.Query.form(Google.YouTube.API.LiveChat.Messages.Request.CreateQuery.self)
        HTTP.Body.json(Google.YouTube.API.LiveChat.Messages.Request.Create.self)
    }
}

extension Google.YouTube.API.LiveChat.Messages.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/liveChat/messages"
        HTTP.Query.form(Google.YouTube.API.LiveChat.Messages.Request.DeleteQuery.self)
    }
}

extension Google.YouTube.API.LiveChat.Messages {
    public enum Request {}
}

extension Google.YouTube.API.LiveChat.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("liveChatId")
        public var liveChatId: String
        public var part: [String]
        public var hl: String?
        @Named("maxResults")
        public var maxResults: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("profileImageSize")
        public var profileImageSize: Int64?

        public init(liveChatId: String, part: [String], hl: String? = nil, maxResults: Int64? = nil, pageToken: String? = nil, profileImageSize: Int64? = nil) {
            self.liveChatId = liveChatId
            self.part = part
            self.hl = hl
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.profileImageSize = profileImageSize
        }
    }
}

extension Google.YouTube.API.LiveChat.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]

        public init(part: [String]) {
            self.part = part
        }
    }
}

extension Google.YouTube.API.LiveChat.Messages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("authorDetails")
        public var authorDetails: Google.YouTube.LiveChatMessageAuthorDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.LiveChatMessageSnippet?

        public init(
            authorDetails: Google.YouTube.LiveChatMessageAuthorDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            snippet: Google.YouTube.LiveChatMessageSnippet? = nil
        ) {
            self.authorDetails = authorDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.snippet = snippet
        }
    }
}

extension Google.YouTube.API.LiveChat.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
