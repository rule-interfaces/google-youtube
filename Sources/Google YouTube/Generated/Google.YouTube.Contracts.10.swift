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

extension Google.YouTube.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CommentThreads: CommentThreads.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.CommentThreads.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.CommentThreadListResponse
            func create(
                _ query: Google.YouTube.API.CommentThreads.Request.CreateQuery,
                _ request: Google.YouTube.API.CommentThreads.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.CommentThread
        }
    }
}

extension Google.YouTube.API.CommentThreads: HTTP.Interface {}

extension Google.YouTube.API.CommentThreads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/commentThreads"
        HTTP.Query.form(Google.YouTube.API.CommentThreads.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.CommentThreads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/commentThreads"
        HTTP.Query.form(Google.YouTube.API.CommentThreads.Request.CreateQuery.self)
        HTTP.Body.json(Google.YouTube.API.CommentThreads.Request.Create.self)
    }
}

extension Google.YouTube.API.CommentThreads {
    public enum Request {}
}

extension Google.YouTube.API.CommentThreads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("allThreadsRelatedToChannelId")
        public var allThreadsRelatedToChannelId: String?
        @Named("channelId")
        public var channelId: String?
        public var id: [String]?
        @Named("maxResults")
        public var maxResults: Int64?
        @Named("moderationStatus")
        public var moderationStatus: Google.YouTube.API.CommentThreads.Request.GetQuery.ModerationStatus?
        public var order: Google.YouTube.API.CommentThreads.Request.GetQuery.Order?
        @Named("pageToken")
        public var pageToken: String?
        @Named("searchTerms")
        public var searchTerms: String?
        @Named("textFormat")
        public var textFormat: Google.YouTube.API.CommentThreads.Request.GetQuery.TextFormat?
        @Named("videoId")
        public var videoId: String?

        public init(
            part: [String],
            allThreadsRelatedToChannelId: String? = nil,
            channelId: String? = nil,
            id: [String]? = nil,
            maxResults: Int64? = nil,
            moderationStatus: Google.YouTube.API.CommentThreads.Request.GetQuery.ModerationStatus? = nil,
            order: Google.YouTube.API.CommentThreads.Request.GetQuery.Order? = nil,
            pageToken: String? = nil,
            searchTerms: String? = nil,
            textFormat: Google.YouTube.API.CommentThreads.Request.GetQuery.TextFormat? = nil,
            videoId: String? = nil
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
        }
    }
}

extension Google.YouTube.API.CommentThreads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]

        public init(part: [String]) {
            self.part = part
        }
    }
}

extension Google.YouTube.API.CommentThreads.Request {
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

extension Google.YouTube.API.CommentThreads.Request.GetQuery {
    public enum ModerationStatus: String, Hashable, Sendable, Form.Coded {
        case published
        case heldForReview
        case likelySpam
        case rejected
    }
}

extension Google.YouTube.API.CommentThreads.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case orderUnspecified
        case time
        case relevance
    }
}

extension Google.YouTube.API.CommentThreads.Request.GetQuery {
    public enum TextFormat: String, Hashable, Sendable, Form.Coded {
        case textFormatUnspecified
        case html
        case plainText
    }
}
