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
            var bind: Google.YouTube.API.LiveBroadcasts.Bind { get }
            var cuepoint: Google.YouTube.API.LiveBroadcasts.Cuepoint { get }
            var transition: Google.YouTube.API.LiveBroadcasts.Transition { get }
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
        @Named("broadcastStatus")
        public var broadcastStatus: Google.YouTube.API.LiveBroadcasts.Request.GetQuery.BroadcastStatus?
        @Named("broadcastType")
        public var broadcastType: Google.YouTube.API.LiveBroadcasts.Request.GetQuery.BroadcastType?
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
            broadcastStatus: Google.YouTube.API.LiveBroadcasts.Request.GetQuery.BroadcastStatus? = nil,
            broadcastType: Google.YouTube.API.LiveBroadcasts.Request.GetQuery.BroadcastType? = nil,
            id: [String]? = nil,
            maxResults: Int64? = nil,
            mine: Bool? = nil,
            onBehalfOfContentOwner: String? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            pageToken: String? = nil
        ) {
            self.part = part
            self.broadcastStatus = broadcastStatus
            self.broadcastType = broadcastType
            self.id = id
            self.maxResults = maxResults
            self.mine = mine
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.pageToken = pageToken
        }
    }
}

extension Google.YouTube.API.LiveBroadcasts.Request {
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

extension Google.YouTube.API.LiveBroadcasts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.LiveBroadcastContentDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        @Named("monetizationDetails")
        public var monetizationDetails: Google.YouTube.LiveBroadcastMonetizationDetails?
        public var snippet: Google.YouTube.LiveBroadcastSnippet?
        public var statistics: Google.YouTube.LiveBroadcastStatistics?
        public var status: Google.YouTube.LiveBroadcastStatus?

        public init(
            contentDetails: Google.YouTube.LiveBroadcastContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            monetizationDetails: Google.YouTube.LiveBroadcastMonetizationDetails? = nil,
            snippet: Google.YouTube.LiveBroadcastSnippet? = nil,
            statistics: Google.YouTube.LiveBroadcastStatistics? = nil,
            status: Google.YouTube.LiveBroadcastStatus? = nil
        ) {
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.monetizationDetails = monetizationDetails
            self.snippet = snippet
            self.statistics = statistics
            self.status = status
        }
    }
}

extension Google.YouTube.API.LiveBroadcasts.Request {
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

extension Google.YouTube.API.LiveBroadcasts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.LiveBroadcastContentDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        @Named("monetizationDetails")
        public var monetizationDetails: Google.YouTube.LiveBroadcastMonetizationDetails?
        public var snippet: Google.YouTube.LiveBroadcastSnippet?
        public var statistics: Google.YouTube.LiveBroadcastStatistics?
        public var status: Google.YouTube.LiveBroadcastStatus?

        public init(
            contentDetails: Google.YouTube.LiveBroadcastContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            monetizationDetails: Google.YouTube.LiveBroadcastMonetizationDetails? = nil,
            snippet: Google.YouTube.LiveBroadcastSnippet? = nil,
            statistics: Google.YouTube.LiveBroadcastStatistics? = nil,
            status: Google.YouTube.LiveBroadcastStatus? = nil
        ) {
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.monetizationDetails = monetizationDetails
            self.snippet = snippet
            self.statistics = statistics
            self.status = status
        }
    }
}

extension Google.YouTube.API.LiveBroadcasts.Request {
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
