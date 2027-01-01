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

extension GoogleYouTubeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CommentThreads: CommentThreads.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.CommentThreadListResponse
            func create(
                _ query: GoogleYouTubeContracts.API.CommentThreads.Request.CreateQuery,
                _ request: GoogleYouTubeContracts.API.CommentThreads.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.CommentThread
        }
    }
}

extension GoogleYouTubeContracts.API.CommentThreads: HTTP.Interface {}

extension GoogleYouTubeContracts.API.CommentThreads.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/commentThreads"
        HTTP.Query.form(GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.CommentThreads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/commentThreads"
        HTTP.Query.form(GoogleYouTubeContracts.API.CommentThreads.Request.CreateQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.CommentThreads.Request.Create.self)
    }
}

extension GoogleYouTubeContracts.API.CommentThreads {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.CommentThreads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("allThreadsRelatedToChannelId")
        public var allThreadsRelatedToChannelId: String?
        @Named("channelId")
        public var channelId: String?
        public var id: [String]?
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("moderationStatus")
        public var moderationStatus: GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery.ModerationStatus?
        public var order: GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery.Order?
        @Named("pageToken")
        public var pageToken: String?
        @Named("searchTerms")
        public var searchTerms: String?
        @Named("textFormat")
        public var textFormat: GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery.TextFormat?
        @Named("videoId")
        public var videoId: String?
        public var fields: String?

        public init(
            part: [String],
            allThreadsRelatedToChannelId: String? = nil,
            channelId: String? = nil,
            id: [String]? = nil,
            maxResults: UInt32? = nil,
            moderationStatus: GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery.ModerationStatus? = nil,
            order: GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery.Order? = nil,
            pageToken: String? = nil,
            searchTerms: String? = nil,
            textFormat: GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery.TextFormat? = nil,
            videoId: String? = nil,
            fields: String? = nil
        ) {
            self.part = part
            self.allThreadsRelatedToChannelId = allThreadsRelatedToChannelId
            self.channelId = channelId
            self.id = id
            self.maxResults = maxResults
            self.moderationStatus = moderationStatus
            self.order = order
            self.pageToken = pageToken
            self.searchTerms = searchTerms
            self.textFormat = textFormat
            self.videoId = videoId
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.CommentThreads.Request {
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

extension GoogleYouTubeContracts.API.CommentThreads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var replies: Google.YouTube.CommentThreadReplies?
        public var snippet: Google.YouTube.CommentThreadSnippet?

        public init(etag: String? = nil, id: String? = nil, kind: String? = nil, replies: Google.YouTube.CommentThreadReplies? = nil, snippet: Google.YouTube.CommentThreadSnippet? = nil) {
            self.etag = etag
            self.id = id
            self.kind = kind
            self.replies = replies
            self.snippet = snippet
        }
    }
}

extension GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery.ModerationStatus {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery.TextFormat {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery {
    public enum ModerationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case published
        case heldForReview
        case likelySpam
        case rejected
    }
}

extension GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case orderUnspecified
        case time
        case relevance
    }
}

extension GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery {
    public enum TextFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case textFormatUnspecified
        case html
        case plainText
    }
}
