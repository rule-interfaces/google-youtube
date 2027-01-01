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
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            var transition: GoogleYouTubeContracts.API.LiveChat.Messages.Transition { get }
            var stream: GoogleYouTubeContracts.API.LiveChat.Messages.Stream { get }
            func list(_ query: GoogleYouTubeContracts.API.LiveChat.Messages.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatMessageListResponse
            func create(
                _ query: GoogleYouTubeContracts.API.LiveChat.Messages.Request.CreateQuery,
                _ request: GoogleYouTubeContracts.API.LiveChat.Messages.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatMessage
            func delete(_ query: GoogleYouTubeContracts.API.LiveChat.Messages.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Messages: HTTP.Interface {}

extension GoogleYouTubeContracts.API.LiveChat.Messages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/liveChat/messages"
        HTTP.Query.form(GoogleYouTubeContracts.API.LiveChat.Messages.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Messages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/liveChat/messages"
        HTTP.Query.form(GoogleYouTubeContracts.API.LiveChat.Messages.Request.CreateQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.LiveChat.Messages.Request.Create.self)
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Messages.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/liveChat/messages"
        HTTP.Query.form(GoogleYouTubeContracts.API.LiveChat.Messages.Request.DeleteQuery.self)
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Messages {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.LiveChat.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("liveChatId")
        public var liveChatId: String
        public var part: [String]
        public var hl: String?
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("profileImageSize")
        public var profileImageSize: UInt32?
        public var fields: String?

        public init(liveChatId: String, part: [String], hl: String? = nil, maxResults: UInt32? = nil, pageToken: String? = nil, profileImageSize: UInt32? = nil, fields: String? = nil) {
            self.liveChatId = liveChatId
            self.part = part
            self.hl = hl
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.profileImageSize = profileImageSize
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Messages.Request {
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

extension GoogleYouTubeContracts.API.LiveChat.Messages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("authorDetails")
        public var authorDetails: Google.YouTube.LiveChatMessageAuthorDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.LiveChatMessageSnippet?

        @inline(never)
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

extension GoogleYouTubeContracts.API.LiveChat.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
