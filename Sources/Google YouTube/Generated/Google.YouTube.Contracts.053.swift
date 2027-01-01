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
    public struct LiveStreams: LiveStreams.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GoogleYouTubeContracts.API.LiveStreams.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveStreamListResponse
            func create(
                _ query: GoogleYouTubeContracts.API.LiveStreams.Request.CreateQuery,
                _ request: GoogleYouTubeContracts.API.LiveStreams.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveStream
            func replace(
                _ query: GoogleYouTubeContracts.API.LiveStreams.Request.ReplaceQuery,
                _ request: GoogleYouTubeContracts.API.LiveStreams.Request.Replace
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveStream
            func delete(_ query: GoogleYouTubeContracts.API.LiveStreams.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension GoogleYouTubeContracts.API.LiveStreams: HTTP.Interface {}

extension GoogleYouTubeContracts.API.LiveStreams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/liveStreams"
        HTTP.Query.form(GoogleYouTubeContracts.API.LiveStreams.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.LiveStreams.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/liveStreams"
        HTTP.Query.form(GoogleYouTubeContracts.API.LiveStreams.Request.CreateQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.LiveStreams.Request.Create.self)
    }
}

extension GoogleYouTubeContracts.API.LiveStreams.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "youtube/v3/liveStreams"
        HTTP.Query.form(GoogleYouTubeContracts.API.LiveStreams.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.LiveStreams.Request.Replace.self)
    }
}

extension GoogleYouTubeContracts.API.LiveStreams.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/liveStreams"
        HTTP.Query.form(GoogleYouTubeContracts.API.LiveStreams.Request.DeleteQuery.self)
    }
}

extension GoogleYouTubeContracts.API.LiveStreams {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.LiveStreams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        public var id: [String]?
        @Named("maxResults")
        public var maxResults: UInt32?
        public var mine: Bool?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(
            part: [String],
            id: [String]? = nil,
            maxResults: UInt32? = nil,
            mine: Bool? = nil,
            onBehalfOfContentOwner: String? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            pageToken: String? = nil,
            fields: String? = nil
        ) {
            self.part = part
            self.id = id
            self.maxResults = maxResults
            self.mine = mine
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.LiveStreams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        public var fields: String?

        public init(part: [String], onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil, fields: String? = nil) {
            self.part = part
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.LiveStreams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cdn: Google.YouTube.CdnSettings?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.LiveStreamContentDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.LiveStreamSnippet?
        public var status: Google.YouTube.LiveStreamStatus?

        public init(
            cdn: Google.YouTube.CdnSettings? = nil,
            contentDetails: Google.YouTube.LiveStreamContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            snippet: Google.YouTube.LiveStreamSnippet? = nil,
            status: Google.YouTube.LiveStreamStatus? = nil
        ) {
            self.cdn = cdn
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.snippet = snippet
            self.status = status
        }
    }
}

extension GoogleYouTubeContracts.API.LiveStreams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        public var fields: String?

        public init(part: [String], onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil, fields: String? = nil) {
            self.part = part
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.LiveStreams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var cdn: Google.YouTube.CdnSettings?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.LiveStreamContentDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.LiveStreamSnippet?
        public var status: Google.YouTube.LiveStreamStatus?

        public init(
            cdn: Google.YouTube.CdnSettings? = nil,
            contentDetails: Google.YouTube.LiveStreamContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            snippet: Google.YouTube.LiveStreamSnippet? = nil,
            status: Google.YouTube.LiveStreamStatus? = nil
        ) {
            self.cdn = cdn
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.snippet = snippet
            self.status = status
        }
    }
}

extension GoogleYouTubeContracts.API.LiveStreams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var id: String
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?

        public init(id: String, onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil) {
            self.id = id
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
        }
    }
}
