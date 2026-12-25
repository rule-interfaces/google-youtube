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
    public struct PlaylistImages: PlaylistImages.Interface, Sendable {
        public protocol Interface {
            var upload: Google.YouTube.API.PlaylistImages.Upload { get }
            func get(_ query: Google.YouTube.API.PlaylistImages.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImageListResponse
            func create(
                _ query: Google.YouTube.API.PlaylistImages.Request.CreateQuery,
                _ request: Google.YouTube.API.PlaylistImages.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage
            func replace(
                _ query: Google.YouTube.API.PlaylistImages.Request.ReplaceQuery,
                _ request: Google.YouTube.API.PlaylistImages.Request.Replace
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage
            func delete(_ query: Google.YouTube.API.PlaylistImages.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension Google.YouTube.API.PlaylistImages: HTTP.Interface {}

extension Google.YouTube.API.PlaylistImages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/playlistImages"
        HTTP.Query.form(Google.YouTube.API.PlaylistImages.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.PlaylistImages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/playlistImages"
        HTTP.Query.form(Google.YouTube.API.PlaylistImages.Request.CreateQuery.self)
        HTTP.Body.json(Google.YouTube.API.PlaylistImages.Request.Create.self)
    }
}

extension Google.YouTube.API.PlaylistImages.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "youtube/v3/playlistImages"
        HTTP.Query.form(Google.YouTube.API.PlaylistImages.Request.ReplaceQuery.self)
        HTTP.Body.json(Google.YouTube.API.PlaylistImages.Request.Replace.self)
    }
}

extension Google.YouTube.API.PlaylistImages.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/playlistImages"
        HTTP.Query.form(Google.YouTube.API.PlaylistImages.Request.DeleteQuery.self)
    }
}

extension Google.YouTube.API.PlaylistImages {
    public enum Request {}
}

extension Google.YouTube.API.PlaylistImages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var parent: String?
        public var part: [String]?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("pageToken")
        public var pageToken: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        @Named("maxResults")
        public var maxResults: Int64?

        public init(
            parent: String? = nil,
            part: [String]? = nil,
            onBehalfOfContentOwner: String? = nil,
            pageToken: String? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            maxResults: Int64? = nil
        ) {
            self.parent = parent
            self.part = part
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.pageToken = pageToken
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.maxResults = maxResults
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        public var part: [String]?

        public init(onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil, part: [String]? = nil) {
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.part = part
        }
    }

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

    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var part: [String]?

        public init(onBehalfOfContentOwner: String? = nil, part: [String]? = nil) {
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.part = part
        }
    }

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
