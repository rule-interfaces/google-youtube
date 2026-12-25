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
    public struct PlaylistItems: PlaylistItems.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.PlaylistItems.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistItemListResponse
            func create(
                _ query: Google.YouTube.API.PlaylistItems.Request.CreateQuery,
                _ request: Google.YouTube.API.PlaylistItems.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistItem
            func replace(
                _ query: Google.YouTube.API.PlaylistItems.Request.ReplaceQuery,
                _ request: Google.YouTube.API.PlaylistItems.Request.Replace
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistItem
            func delete(_ query: Google.YouTube.API.PlaylistItems.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension Google.YouTube.API.PlaylistItems: HTTP.Interface {}

extension Google.YouTube.API.PlaylistItems.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/playlistItems"
        HTTP.Query.form(Google.YouTube.API.PlaylistItems.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.PlaylistItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/playlistItems"
        HTTP.Query.form(Google.YouTube.API.PlaylistItems.Request.CreateQuery.self)
        HTTP.Body.json(Google.YouTube.API.PlaylistItems.Request.Create.self)
    }
}

extension Google.YouTube.API.PlaylistItems.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "youtube/v3/playlistItems"
        HTTP.Query.form(Google.YouTube.API.PlaylistItems.Request.ReplaceQuery.self)
        HTTP.Body.json(Google.YouTube.API.PlaylistItems.Request.Replace.self)
    }
}

extension Google.YouTube.API.PlaylistItems.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/playlistItems"
        HTTP.Query.form(Google.YouTube.API.PlaylistItems.Request.DeleteQuery.self)
    }
}

extension Google.YouTube.API.PlaylistItems {
    public enum Request {}
}

extension Google.YouTube.API.PlaylistItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("playlistId")
        public var playlistId: String?
        @Named("videoId")
        public var videoId: String?
        @Named("pageToken")
        public var pageToken: String?
        public var id: [String]?
        @Named("maxResults")
        public var maxResults: Int64?

        public init(part: [String], onBehalfOfContentOwner: String? = nil, playlistId: String? = nil, videoId: String? = nil, pageToken: String? = nil, id: [String]? = nil, maxResults: Int64? = nil) {
            self.part = part
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.playlistId = playlistId
            self.videoId = videoId
            self.pageToken = pageToken
            self.id = id
            self.maxResults = maxResults
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?

        public init(part: [String], onBehalfOfContentOwner: String? = nil) {
            self.part = part
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: Google.YouTube.PlaylistItemStatus?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.PlaylistItemContentDetails?
        public var kind: String?
        public var snippet: Google.YouTube.PlaylistItemSnippet?
        public var etag: String?

        public init(
            id: String? = nil,
            status: Google.YouTube.PlaylistItemStatus? = nil,
            contentDetails: Google.YouTube.PlaylistItemContentDetails? = nil,
            kind: String? = nil,
            snippet: Google.YouTube.PlaylistItemSnippet? = nil,
            etag: String? = nil
        ) {
            self.id = id
            self.status = status
            self.contentDetails = contentDetails
            self.kind = kind
            self.snippet = snippet
            self.etag = etag
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?

        public init(part: [String], onBehalfOfContentOwner: String? = nil) {
            self.part = part
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: Google.YouTube.PlaylistItemStatus?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.PlaylistItemContentDetails?
        public var kind: String?
        public var snippet: Google.YouTube.PlaylistItemSnippet?
        public var etag: String?

        public init(
            id: String? = nil,
            status: Google.YouTube.PlaylistItemStatus? = nil,
            contentDetails: Google.YouTube.PlaylistItemContentDetails? = nil,
            kind: String? = nil,
            snippet: Google.YouTube.PlaylistItemSnippet? = nil,
            etag: String? = nil
        ) {
            self.id = id
            self.status = status
            self.contentDetails = contentDetails
            self.kind = kind
            self.snippet = snippet
            self.etag = etag
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var id: String
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?

        public init(id: String, onBehalfOfContentOwner: String? = nil) {
            self.id = id
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
        }
    }
}
