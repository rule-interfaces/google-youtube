public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleYouTubeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Captions: Captions.Interface, Sendable {
        public protocol Interface {
            var upload: GoogleYouTubeContracts.API.Captions.Upload { get }
            var resumable: GoogleYouTubeContracts.API.Captions.Resumable { get }
            func list(_ query: GoogleYouTubeContracts.API.Captions.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.CaptionListResponse
            func create(
                _ query: GoogleYouTubeContracts.API.Captions.Request.CreateQuery,
                _ request: GoogleYouTubeContracts.API.Captions.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption
            func replace(
                _ query: GoogleYouTubeContracts.API.Captions.Request.ReplaceQuery,
                _ request: GoogleYouTubeContracts.API.Captions.Request.Replace
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption
            func delete(_ query: GoogleYouTubeContracts.API.Captions.Request.DeleteQuery) async throws(Google.YouTube.Failure)
            func get(id: String, _ query: GoogleYouTubeContracts.API.Captions.Request.GetQuery) async throws(Google.YouTube.Failure) -> [Byte]
        }
    }
}

extension GoogleYouTubeContracts.API.Captions: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Captions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/captions"
        HTTP.Query.form(GoogleYouTubeContracts.API.Captions.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.Captions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/captions"
        HTTP.Query.form(GoogleYouTubeContracts.API.Captions.Request.CreateQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.Captions.Request.Create.self)
    }
}

extension GoogleYouTubeContracts.API.Captions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "youtube/v3/captions"
        HTTP.Query.form(GoogleYouTubeContracts.API.Captions.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.Captions.Request.Replace.self)
    }
}

extension GoogleYouTubeContracts.API.Captions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/captions"
        HTTP.Query.form(GoogleYouTubeContracts.API.Captions.Request.DeleteQuery.self)
    }
}

extension GoogleYouTubeContracts.API.Captions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/captions"
        \.id
        HTTP.Query.form(GoogleYouTubeContracts.API.Captions.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Google.YouTube.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Google.YouTube.Failure.refusal)
    }
}

extension GoogleYouTubeContracts.API.Captions {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Captions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("videoId")
        public var videoId: String
        public var id: [String]?
        @Named("onBehalfOf")
        public var onBehalfOf: String?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var fields: String?

        public init(part: [String], videoId: String, id: [String]? = nil, onBehalfOf: String? = nil, onBehalfOfContentOwner: String? = nil, fields: String? = nil) {
            self.part = part
            self.videoId = videoId
            self.id = id
            self.onBehalfOf = onBehalfOf
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.Captions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOf")
        public var onBehalfOf: String?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var sync: Bool?
        public var fields: String?

        public init(part: [String], onBehalfOf: String? = nil, onBehalfOfContentOwner: String? = nil, sync: Bool? = nil, fields: String? = nil) {
            self.part = part
            self.onBehalfOf = onBehalfOf
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.sync = sync
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.Captions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.CaptionSnippet?

        public init(etag: String? = nil, id: String? = nil, kind: String? = nil, snippet: Google.YouTube.CaptionSnippet? = nil) {
            self.etag = etag
            self.id = id
            self.kind = kind
            self.snippet = snippet
        }
    }
}

extension GoogleYouTubeContracts.API.Captions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOf")
        public var onBehalfOf: String?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var sync: Bool?
        public var fields: String?

        public init(part: [String], onBehalfOf: String? = nil, onBehalfOfContentOwner: String? = nil, sync: Bool? = nil, fields: String? = nil) {
            self.part = part
            self.onBehalfOf = onBehalfOf
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.sync = sync
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.Captions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.CaptionSnippet?

        public init(etag: String? = nil, id: String? = nil, kind: String? = nil, snippet: Google.YouTube.CaptionSnippet? = nil) {
            self.etag = etag
            self.id = id
            self.kind = kind
            self.snippet = snippet
        }
    }
}

extension GoogleYouTubeContracts.API.Captions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var id: String
        @Named("onBehalfOf")
        public var onBehalfOf: String?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?

        public init(id: String, onBehalfOf: String? = nil, onBehalfOfContentOwner: String? = nil) {
            self.id = id
            self.onBehalfOf = onBehalfOf
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
        }
    }
}

extension GoogleYouTubeContracts.API.Captions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("onBehalfOf")
        public var onBehalfOf: String?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var tfmt: String?
        public var tlang: String?

        public init(onBehalfOf: String? = nil, onBehalfOfContentOwner: String? = nil, tfmt: String? = nil, tlang: String? = nil) {
            self.onBehalfOf = onBehalfOf
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.tfmt = tfmt
            self.tlang = tlang
        }
    }
}
