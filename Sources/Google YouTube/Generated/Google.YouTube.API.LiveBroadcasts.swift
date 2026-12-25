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
    public struct LiveBroadcasts: LiveBroadcasts.Interface, Sendable {
        public protocol Interface {
            var transition: Google.YouTube.API.LiveBroadcasts.Transition { get }
            var cuepoint: Google.YouTube.API.LiveBroadcasts.Cuepoint { get }
            var bind: Google.YouTube.API.LiveBroadcasts.Bind { get }
            func get(_ query: Google.YouTube.API.LiveBroadcasts.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcastListResponse
            func create(
                _ query: Google.YouTube.API.LiveBroadcasts.Request.CreateQuery,
                _ request: Google.YouTube.API.LiveBroadcasts.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcast
            func replace(
                _ query: Google.YouTube.API.LiveBroadcasts.Request.ReplaceQuery,
                _ request: Google.YouTube.API.LiveBroadcasts.Request.Replace
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcast
            func delete(_ query: Google.YouTube.API.LiveBroadcasts.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension Google.YouTube.API.LiveBroadcasts: HTTP.Interface {}

extension Google.YouTube.API.LiveBroadcasts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/liveBroadcasts"
        HTTP.Query.form(Google.YouTube.API.LiveBroadcasts.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.LiveBroadcasts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/liveBroadcasts"
        HTTP.Query.form(Google.YouTube.API.LiveBroadcasts.Request.CreateQuery.self)
        HTTP.Body.json(Google.YouTube.API.LiveBroadcasts.Request.Create.self)
    }
}

extension Google.YouTube.API.LiveBroadcasts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "youtube/v3/liveBroadcasts"
        HTTP.Query.form(Google.YouTube.API.LiveBroadcasts.Request.ReplaceQuery.self)
        HTTP.Body.json(Google.YouTube.API.LiveBroadcasts.Request.Replace.self)
    }
}

extension Google.YouTube.API.LiveBroadcasts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/liveBroadcasts"
        HTTP.Query.form(Google.YouTube.API.LiveBroadcasts.Request.DeleteQuery.self)
    }
}

extension Google.YouTube.API.LiveBroadcasts {
    public enum Request {}
}

extension Google.YouTube.API.LiveBroadcasts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        public var id: [String]?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("pageToken")
        public var pageToken: String?
        @Named("maxResults")
        public var maxResults: Int64?
        @Named("broadcastStatus")
        public var broadcastStatus: Google.YouTube.API.LiveBroadcasts.Request.GetQuery.BroadcastStatus?
        public var mine: Bool?
        @Named("broadcastType")
        public var broadcastType: Google.YouTube.API.LiveBroadcasts.Request.GetQuery.BroadcastType?

        public init(
            part: [String],
            onBehalfOfContentOwnerChannel: String? = nil,
            id: [String]? = nil,
            onBehalfOfContentOwner: String? = nil,
            pageToken: String? = nil,
            maxResults: Int64? = nil,
            broadcastStatus: Google.YouTube.API.LiveBroadcasts.Request.GetQuery.BroadcastStatus? = nil,
            mine: Bool? = nil,
            broadcastType: Google.YouTube.API.LiveBroadcasts.Request.GetQuery.BroadcastType? = nil
        ) {
            self.part = part
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.id = id
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.pageToken = pageToken
            self.maxResults = maxResults
            self.broadcastStatus = broadcastStatus
            self.mine = mine
            self.broadcastType = broadcastType
        }
    }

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

    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var snippet: Google.YouTube.LiveBroadcastSnippet?
        public var status: Google.YouTube.LiveBroadcastStatus?
        public var statistics: Google.YouTube.LiveBroadcastStatistics?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.LiveBroadcastContentDetails?
        public var etag: String?
        public var id: String?
        @Named("monetizationDetails")
        public var monetizationDetails: Google.YouTube.LiveBroadcastMonetizationDetails?
        public var kind: String?

        public init(
            snippet: Google.YouTube.LiveBroadcastSnippet? = nil,
            status: Google.YouTube.LiveBroadcastStatus? = nil,
            statistics: Google.YouTube.LiveBroadcastStatistics? = nil,
            contentDetails: Google.YouTube.LiveBroadcastContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            monetizationDetails: Google.YouTube.LiveBroadcastMonetizationDetails? = nil,
            kind: String? = nil
        ) {
            self.snippet = snippet
            self.status = status
            self.statistics = statistics
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.monetizationDetails = monetizationDetails
            self.kind = kind
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?

        public init(part: [String], onBehalfOfContentOwnerChannel: String? = nil, onBehalfOfContentOwner: String? = nil) {
            self.part = part
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var snippet: Google.YouTube.LiveBroadcastSnippet?
        public var status: Google.YouTube.LiveBroadcastStatus?
        public var statistics: Google.YouTube.LiveBroadcastStatistics?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.LiveBroadcastContentDetails?
        public var etag: String?
        public var id: String?
        @Named("monetizationDetails")
        public var monetizationDetails: Google.YouTube.LiveBroadcastMonetizationDetails?
        public var kind: String?

        public init(
            snippet: Google.YouTube.LiveBroadcastSnippet? = nil,
            status: Google.YouTube.LiveBroadcastStatus? = nil,
            statistics: Google.YouTube.LiveBroadcastStatistics? = nil,
            contentDetails: Google.YouTube.LiveBroadcastContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            monetizationDetails: Google.YouTube.LiveBroadcastMonetizationDetails? = nil,
            kind: String? = nil
        ) {
            self.snippet = snippet
            self.status = status
            self.statistics = statistics
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.monetizationDetails = monetizationDetails
            self.kind = kind
        }
    }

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

extension Google.YouTube.API.LiveBroadcasts.Request.GetQuery {
    public enum BroadcastStatus: String, Hashable, Sendable, Form.Coded {
        case broadcastStatusFilterUnspecified
        case all
        case active
        case upcoming
        case completed
    }
}

extension Google.YouTube.API.LiveBroadcasts.Request.GetQuery {
    public enum BroadcastType: String, Hashable, Sendable, Form.Coded {
        case broadcastTypeFilterUnspecified
        case all
        case event
        case persistent
    }
}
