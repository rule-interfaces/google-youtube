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
    public struct LiveStreams: LiveStreams.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.LiveStreams.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveStreamListResponse
            func create(
                _ query: Google.YouTube.API.LiveStreams.Request.CreateQuery,
                _ request: Google.YouTube.API.LiveStreams.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveStream
            func replace(
                _ query: Google.YouTube.API.LiveStreams.Request.ReplaceQuery,
                _ request: Google.YouTube.API.LiveStreams.Request.Replace
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveStream
            func delete(_ query: Google.YouTube.API.LiveStreams.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension Google.YouTube.API.LiveStreams: HTTP.Interface {}

extension Google.YouTube.API.LiveStreams.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/liveStreams"
        HTTP.Query.form(Google.YouTube.API.LiveStreams.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.LiveStreams.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/liveStreams"
        HTTP.Query.form(Google.YouTube.API.LiveStreams.Request.CreateQuery.self)
        HTTP.Body.json(Google.YouTube.API.LiveStreams.Request.Create.self)
    }
}

extension Google.YouTube.API.LiveStreams.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "youtube/v3/liveStreams"
        HTTP.Query.form(Google.YouTube.API.LiveStreams.Request.ReplaceQuery.self)
        HTTP.Body.json(Google.YouTube.API.LiveStreams.Request.Replace.self)
    }
}

extension Google.YouTube.API.LiveStreams.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/liveStreams"
        HTTP.Query.form(Google.YouTube.API.LiveStreams.Request.DeleteQuery.self)
    }
}

extension Google.YouTube.API.LiveStreams {
    public enum Request {}
}

extension Google.YouTube.API.LiveStreams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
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
            id: [String]? = nil,
            maxResults: Int64? = nil,
            mine: Bool? = nil,
            onBehalfOfContentOwner: String? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            pageToken: String? = nil
        ) {
            self.part = part
            self.id = id
            self.maxResults = maxResults
            self.mine = mine
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.pageToken = pageToken
        }
    }
}

extension Google.YouTube.API.LiveStreams.Request {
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

extension Google.YouTube.API.LiveStreams.Request {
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

extension Google.YouTube.API.LiveStreams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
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

extension Google.YouTube.API.LiveStreams.Request {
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

extension Google.YouTube.API.LiveStreams.Request {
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
