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
    public struct PlaylistImages: PlaylistImages.Interface, Sendable {
        public protocol Interface {
            var upload: GoogleYouTubeContracts.API.PlaylistImages.Upload { get }
            var resumable: GoogleYouTubeContracts.API.PlaylistImages.Resumable { get }
            func list(_ query: GoogleYouTubeContracts.API.PlaylistImages.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImageListResponse
            func create(
                _ query: GoogleYouTubeContracts.API.PlaylistImages.Request.CreateQuery,
                _ request: GoogleYouTubeContracts.API.PlaylistImages.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage
            func replace(
                _ query: GoogleYouTubeContracts.API.PlaylistImages.Request.ReplaceQuery,
                _ request: GoogleYouTubeContracts.API.PlaylistImages.Request.Replace
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage
            func delete(_ query: GoogleYouTubeContracts.API.PlaylistImages.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension GoogleYouTubeContracts.API.PlaylistImages: HTTP.Interface {}

extension GoogleYouTubeContracts.API.PlaylistImages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/playlistImages"
        HTTP.Query.form(GoogleYouTubeContracts.API.PlaylistImages.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.PlaylistImages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/playlistImages"
        HTTP.Query.form(GoogleYouTubeContracts.API.PlaylistImages.Request.CreateQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.PlaylistImages.Request.Create.self)
    }
}

extension GoogleYouTubeContracts.API.PlaylistImages.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "youtube/v3/playlistImages"
        HTTP.Query.form(GoogleYouTubeContracts.API.PlaylistImages.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.PlaylistImages.Request.Replace.self)
    }
}

extension GoogleYouTubeContracts.API.PlaylistImages.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/playlistImages"
        HTTP.Query.form(GoogleYouTubeContracts.API.PlaylistImages.Request.DeleteQuery.self)
    }
}

extension GoogleYouTubeContracts.API.PlaylistImages {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.PlaylistImages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        @Named("pageToken")
        public var pageToken: String?
        public var parent: String?
        public var part: [String]?
        public var fields: String?

        public init(
            maxResults: UInt32? = nil,
            onBehalfOfContentOwner: String? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            pageToken: String? = nil,
            parent: String? = nil,
            part: [String]? = nil,
            fields: String? = nil
        ) {
            self.maxResults = maxResults
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.pageToken = pageToken
            self.parent = parent
            self.part = part
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.PlaylistImages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        public var part: [String]?
        public var fields: String?

        public init(onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil, part: [String]? = nil, fields: String? = nil) {
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.part = part
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.PlaylistImages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.PlaylistImageSnippet?

        public init(id: String? = nil, kind: String? = nil, snippet: Google.YouTube.PlaylistImageSnippet? = nil) {
            self.id = id
            self.kind = kind
            self.snippet = snippet
        }
    }
}

extension GoogleYouTubeContracts.API.PlaylistImages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var part: [String]?
        public var fields: String?

        public init(onBehalfOfContentOwner: String? = nil, part: [String]? = nil, fields: String? = nil) {
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.part = part
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.PlaylistImages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.PlaylistImageSnippet?

        public init(id: String? = nil, kind: String? = nil, snippet: Google.YouTube.PlaylistImageSnippet? = nil) {
            self.id = id
            self.kind = kind
            self.snippet = snippet
        }
    }
}

extension GoogleYouTubeContracts.API.PlaylistImages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var id: String?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?

        public init(id: String? = nil, onBehalfOfContentOwner: String? = nil) {
            self.id = id
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
        }
    }
}
