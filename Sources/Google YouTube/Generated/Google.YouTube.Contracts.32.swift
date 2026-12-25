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
    public struct Playlists: Playlists.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.Playlists.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistListResponse
            func create(
                _ query: Google.YouTube.API.Playlists.Request.CreateQuery,
                _ request: Google.YouTube.API.Playlists.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.Playlist
            func replace(
                _ query: Google.YouTube.API.Playlists.Request.ReplaceQuery,
                _ request: Google.YouTube.API.Playlists.Request.Replace
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.Playlist
            func delete(_ query: Google.YouTube.API.Playlists.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension Google.YouTube.API.Playlists: HTTP.Interface {}

extension Google.YouTube.API.Playlists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/playlists"
        HTTP.Query.form(Google.YouTube.API.Playlists.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.Playlists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/playlists"
        HTTP.Query.form(Google.YouTube.API.Playlists.Request.CreateQuery.self)
        HTTP.Body.json(Google.YouTube.API.Playlists.Request.Create.self)
    }
}

extension Google.YouTube.API.Playlists.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "youtube/v3/playlists"
        HTTP.Query.form(Google.YouTube.API.Playlists.Request.ReplaceQuery.self)
        HTTP.Body.json(Google.YouTube.API.Playlists.Request.Replace.self)
    }
}

extension Google.YouTube.API.Playlists.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/playlists"
        HTTP.Query.form(Google.YouTube.API.Playlists.Request.DeleteQuery.self)
    }
}

extension Google.YouTube.API.Playlists {
    public enum Request {}
}

extension Google.YouTube.API.Playlists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("channelId")
        public var channelId: String?
        public var hl: String?
        public var id: [String]?
        @Named("maxResults")
        public var maxResults: Int64?
        public var mine: Bool?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        @Named("pageToken")
        public var pageToken: String?

        public init(
            part: [String],
            channelId: String? = nil,
            hl: String? = nil,
            id: [String]? = nil,
            maxResults: Int64? = nil,
            mine: Bool? = nil,
            onBehalfOfContentOwner: String? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            pageToken: String? = nil
        ) {
            self.part = part
            self.channelId = channelId
            self.hl = hl
            self.id = id
            self.maxResults = maxResults
            self.mine = mine
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.pageToken = pageToken
        }
    }
}

extension Google.YouTube.API.Playlists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?

        public init(part: [String], onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil) {
            self.part = part
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
        }
    }
}

extension Google.YouTube.API.Playlists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.PlaylistContentDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var localizations: [String: Google.YouTube.PlaylistLocalization]?
        public var player: Google.YouTube.PlaylistPlayer?
        public var snippet: Google.YouTube.PlaylistSnippet?
        public var status: Google.YouTube.PlaylistStatus?

        public init(
            contentDetails: Google.YouTube.PlaylistContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            localizations: [String: Google.YouTube.PlaylistLocalization]? = nil,
            player: Google.YouTube.PlaylistPlayer? = nil,
            snippet: Google.YouTube.PlaylistSnippet? = nil,
            status: Google.YouTube.PlaylistStatus? = nil
        ) {
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.localizations = localizations
            self.player = player
            self.snippet = snippet
            self.status = status
        }
    }
}

extension Google.YouTube.API.Playlists.Request {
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
}

extension Google.YouTube.API.Playlists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.PlaylistContentDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var localizations: [String: Google.YouTube.PlaylistLocalization]?
        public var player: Google.YouTube.PlaylistPlayer?
        public var snippet: Google.YouTube.PlaylistSnippet?
        public var status: Google.YouTube.PlaylistStatus?

        public init(
            contentDetails: Google.YouTube.PlaylistContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            localizations: [String: Google.YouTube.PlaylistLocalization]? = nil,
            player: Google.YouTube.PlaylistPlayer? = nil,
            snippet: Google.YouTube.PlaylistSnippet? = nil,
            status: Google.YouTube.PlaylistStatus? = nil
        ) {
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.localizations = localizations
            self.player = player
            self.snippet = snippet
            self.status = status
        }
    }
}

extension Google.YouTube.API.Playlists.Request {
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
