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
        public var part: [String]
        @Named("liveChatId")
        public var liveChatId: String
        @Named("profileImageSize")
        public var profileImageSize: Int64?
        @Named("maxResults")
        public var maxResults: Int64?
        @Named("pageToken")
        public var pageToken: String?
        public var hl: String?

        public init(part: [String], liveChatId: String, profileImageSize: Int64? = nil, maxResults: Int64? = nil, pageToken: String? = nil, hl: String? = nil) {
            self.part = part
            self.liveChatId = liveChatId
            self.profileImageSize = profileImageSize
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.hl = hl
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]

        public init(part: [String]) {
            self.part = part
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var snippet: Google.YouTube.LiveChatMessageSnippet?
        public var kind: String?
        public var id: String?
        @Named("authorDetails")
        public var authorDetails: Google.YouTube.LiveChatMessageAuthorDetails?

        public init(
            etag: String? = nil,
            snippet: Google.YouTube.LiveChatMessageSnippet? = nil,
            kind: String? = nil,
            id: String? = nil,
            authorDetails: Google.YouTube.LiveChatMessageAuthorDetails? = nil
        ) {
            self.etag = etag
            self.snippet = snippet
            self.kind = kind
            self.id = id
            self.authorDetails = authorDetails
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
