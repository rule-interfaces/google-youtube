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
    public struct Comments: Comments.Interface, Sendable {
        public protocol Interface {
            var markAsSpam: GoogleYouTubeContracts.API.Comments.MarkAsSpam { get }
            var setModerationStatus: GoogleYouTubeContracts.API.Comments.SetModerationStatus { get }
            func list(_ query: GoogleYouTubeContracts.API.Comments.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.CommentListResponse
            func create(
                _ query: GoogleYouTubeContracts.API.Comments.Request.CreateQuery,
                _ request: GoogleYouTubeContracts.API.Comments.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.Comment
            func replace(
                _ query: GoogleYouTubeContracts.API.Comments.Request.ReplaceQuery,
                _ request: GoogleYouTubeContracts.API.Comments.Request.Replace
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.Comment
            func delete(_ query: GoogleYouTubeContracts.API.Comments.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension GoogleYouTubeContracts.API.Comments: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Comments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/comments"
        HTTP.Query.form(GoogleYouTubeContracts.API.Comments.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.Comments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/comments"
        HTTP.Query.form(GoogleYouTubeContracts.API.Comments.Request.CreateQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.Comments.Request.Create.self)
    }
}

extension GoogleYouTubeContracts.API.Comments.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "youtube/v3/comments"
        HTTP.Query.form(GoogleYouTubeContracts.API.Comments.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.Comments.Request.Replace.self)
    }
}

extension GoogleYouTubeContracts.API.Comments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/comments"
        HTTP.Query.form(GoogleYouTubeContracts.API.Comments.Request.DeleteQuery.self)
    }
}

extension GoogleYouTubeContracts.API.Comments {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        public var id: [String]?
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("parentId")
        public var parentId: String?
        @Named("textFormat")
        public var textFormat: GoogleYouTubeContracts.API.Comments.Request.ListQuery.TextFormat?
        public var fields: String?

        public init(
            part: [String],
            id: [String]? = nil,
            maxResults: UInt32? = nil,
            pageToken: String? = nil,
            parentId: String? = nil,
            textFormat: GoogleYouTubeContracts.API.Comments.Request.ListQuery.TextFormat? = nil,
            fields: String? = nil
        ) {
            self.part = part
            self.id = id
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.parentId = parentId
            self.textFormat = textFormat
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.Comments.Request {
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

extension GoogleYouTubeContracts.API.Comments.Request {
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

extension GoogleYouTubeContracts.API.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        public var fields: String?

        public init(part: [String], fields: String? = nil) {
            self.part = part
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.Comments.Request {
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

extension GoogleYouTubeContracts.API.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension GoogleYouTubeContracts.API.Comments.Request.ListQuery.TextFormat {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.Comments.Request.ListQuery {
    public enum TextFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case textFormatUnspecified
        case html
        case plainText
    }
}
