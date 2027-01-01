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
    public struct PlaylistItems: PlaylistItems.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GoogleYouTubeContracts.API.PlaylistItems.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistItemListResponse
            func create(
                _ query: GoogleYouTubeContracts.API.PlaylistItems.Request.CreateQuery,
                _ request: GoogleYouTubeContracts.API.PlaylistItems.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistItem
            func replace(
                _ query: GoogleYouTubeContracts.API.PlaylistItems.Request.ReplaceQuery,
                _ request: GoogleYouTubeContracts.API.PlaylistItems.Request.Replace
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistItem
            func delete(_ query: GoogleYouTubeContracts.API.PlaylistItems.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension GoogleYouTubeContracts.API.PlaylistItems: HTTP.Interface {}

extension GoogleYouTubeContracts.API.PlaylistItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/playlistItems"
        HTTP.Query.form(GoogleYouTubeContracts.API.PlaylistItems.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.PlaylistItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/playlistItems"
        HTTP.Query.form(GoogleYouTubeContracts.API.PlaylistItems.Request.CreateQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.PlaylistItems.Request.Create.self)
    }
}

extension GoogleYouTubeContracts.API.PlaylistItems.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "youtube/v3/playlistItems"
        HTTP.Query.form(GoogleYouTubeContracts.API.PlaylistItems.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.PlaylistItems.Request.Replace.self)
    }
}

extension GoogleYouTubeContracts.API.PlaylistItems.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/playlistItems"
        HTTP.Query.form(GoogleYouTubeContracts.API.PlaylistItems.Request.DeleteQuery.self)
    }
}

extension GoogleYouTubeContracts.API.PlaylistItems {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.PlaylistItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        public var id: [String]?
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("pageToken")
        public var pageToken: String?
        @Named("playlistId")
        public var playlistId: String?
        @Named("videoId")
        public var videoId: String?
        public var fields: String?

        public init(
            part: [String],
            id: [String]? = nil,
            maxResults: UInt32? = nil,
            onBehalfOfContentOwner: String? = nil,
            pageToken: String? = nil,
            playlistId: String? = nil,
            videoId: String? = nil,
            fields: String? = nil
        ) {
            self.part = part
            self.id = id
            self.maxResults = maxResults
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.pageToken = pageToken
            self.playlistId = playlistId
            self.videoId = videoId
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.PlaylistItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var fields: String?

        public init(part: [String], onBehalfOfContentOwner: String? = nil, fields: String? = nil) {
            self.part = part
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.PlaylistItems.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.PlaylistItemContentDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.PlaylistItemSnippet?
        public var status: Google.YouTube.PlaylistItemStatus?

        @inline(never)
        public init(
            contentDetails: Google.YouTube.PlaylistItemContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            snippet: Google.YouTube.PlaylistItemSnippet? = nil,
            status: Google.YouTube.PlaylistItemStatus? = nil
        ) {
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.snippet = snippet
            self.status = status
        }
    }
}

extension GoogleYouTubeContracts.API.PlaylistItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var fields: String?

        public init(part: [String], onBehalfOfContentOwner: String? = nil, fields: String? = nil) {
            self.part = part
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.PlaylistItems.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.PlaylistItemContentDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.PlaylistItemSnippet?
        public var status: Google.YouTube.PlaylistItemStatus?

        @inline(never)
        public init(
            contentDetails: Google.YouTube.PlaylistItemContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            snippet: Google.YouTube.PlaylistItemSnippet? = nil,
            status: Google.YouTube.PlaylistItemStatus? = nil
        ) {
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.snippet = snippet
            self.status = status
        }
    }
}

extension GoogleYouTubeContracts.API.PlaylistItems.Request {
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
