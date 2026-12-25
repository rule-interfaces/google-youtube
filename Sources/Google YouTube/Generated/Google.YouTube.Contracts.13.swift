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
    public struct Comments: Comments.Interface, Sendable {
        public protocol Interface {
            var markAsSpam: Google.YouTube.API.Comments.MarkAsSpam { get }
            var setModerationStatus: Google.YouTube.API.Comments.SetModerationStatus { get }
            func get(_ query: Google.YouTube.API.Comments.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.CommentListResponse
            func create(_ query: Google.YouTube.API.Comments.Request.CreateQuery, _ request: Google.YouTube.API.Comments.Request.Create) async throws(Google.YouTube.Failure) -> Google.YouTube.Comment
            func replace(
                _ query: Google.YouTube.API.Comments.Request.ReplaceQuery,
                _ request: Google.YouTube.API.Comments.Request.Replace
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.Comment
            func delete(_ query: Google.YouTube.API.Comments.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension Google.YouTube.API.Comments: HTTP.Interface {}

extension Google.YouTube.API.Comments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/comments"
        HTTP.Query.form(Google.YouTube.API.Comments.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.Comments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/comments"
        HTTP.Query.form(Google.YouTube.API.Comments.Request.CreateQuery.self)
        HTTP.Body.json(Google.YouTube.API.Comments.Request.Create.self)
    }
}

extension Google.YouTube.API.Comments.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "youtube/v3/comments"
        HTTP.Query.form(Google.YouTube.API.Comments.Request.ReplaceQuery.self)
        HTTP.Body.json(Google.YouTube.API.Comments.Request.Replace.self)
    }
}

extension Google.YouTube.API.Comments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/comments"
        HTTP.Query.form(Google.YouTube.API.Comments.Request.DeleteQuery.self)
    }
}

extension Google.YouTube.API.Comments {
    public enum Request {}
}

extension Google.YouTube.API.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        public var id: [String]?
        @Named("maxResults")
        public var maxResults: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("parentId")
        public var parentId: String?
        @Named("textFormat")
        public var textFormat: Google.YouTube.API.Comments.Request.GetQuery.TextFormat?

        public init(
            part: [String],
            id: [String]? = nil,
            maxResults: Int64? = nil,
            pageToken: String? = nil,
            parentId: String? = nil,
            textFormat: Google.YouTube.API.Comments.Request.GetQuery.TextFormat? = nil
        ) {
            self.part = part
            self.id = id
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.parentId = parentId
            self.textFormat = textFormat
        }
    }
}

extension Google.YouTube.API.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]

        public init(part: [String]) {
            self.part = part
        }
    }
}

extension Google.YouTube.API.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.CommentSnippet?

        public init(etag: String? = nil, id: String? = nil, kind: String? = nil, snippet: Google.YouTube.CommentSnippet? = nil) {
            self.etag = etag
            self.id = id
            self.kind = kind
            self.snippet = snippet
        }
    }
}

extension Google.YouTube.API.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]

        public init(part: [String]) {
            self.part = part
        }
    }
}

extension Google.YouTube.API.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.CommentSnippet?

        public init(etag: String? = nil, id: String? = nil, kind: String? = nil, snippet: Google.YouTube.CommentSnippet? = nil) {
            self.etag = etag
            self.id = id
            self.kind = kind
            self.snippet = snippet
        }
    }
}

extension Google.YouTube.API.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Google.YouTube.API.Comments.Request.GetQuery {
    public enum TextFormat: String, Hashable, Sendable, Form.Coded {
        case textFormatUnspecified
        case html
        case plainText
    }
}
