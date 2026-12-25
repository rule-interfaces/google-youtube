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
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.Subscriptions.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.SubscriptionListResponse
            func create(
                _ query: Google.YouTube.API.Subscriptions.Request.CreateQuery,
                _ request: Google.YouTube.API.Subscriptions.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.Subscription
            func delete(_ query: Google.YouTube.API.Subscriptions.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension Google.YouTube.API.Subscriptions: HTTP.Interface {}

extension Google.YouTube.API.Subscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/subscriptions"
        HTTP.Query.form(Google.YouTube.API.Subscriptions.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.Subscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/subscriptions"
        HTTP.Query.form(Google.YouTube.API.Subscriptions.Request.CreateQuery.self)
        HTTP.Body.json(Google.YouTube.API.Subscriptions.Request.Create.self)
    }
}

extension Google.YouTube.API.Subscriptions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/subscriptions"
        HTTP.Query.form(Google.YouTube.API.Subscriptions.Request.DeleteQuery.self)
    }
}

extension Google.YouTube.API.Subscriptions {
    public enum Request {}
}

extension Google.YouTube.API.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("channelId")
        public var channelId: String?
        @Named("forChannelId")
        public var forChannelId: String?
        public var id: [String]?
        @Named("maxResults")
        public var maxResults: Int64?
        public var mine: Bool?
        @Named("myRecentSubscribers")
        public var myRecentSubscribers: Bool?
        @Named("mySubscribers")
        public var mySubscribers: Bool?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        public var order: Google.YouTube.API.Subscriptions.Request.GetQuery.Order?
        @Named("pageToken")
        public var pageToken: String?

        public init(
            part: [String],
            channelId: String? = nil,
            forChannelId: String? = nil,
            id: [String]? = nil,
            maxResults: Int64? = nil,
            mine: Bool? = nil,
            myRecentSubscribers: Bool? = nil,
            mySubscribers: Bool? = nil,
            onBehalfOfContentOwner: String? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            order: Google.YouTube.API.Subscriptions.Request.GetQuery.Order? = nil,
            pageToken: String? = nil
        ) {
            self.part = part
            self.channelId = channelId
            self.forChannelId = forChannelId
            self.id = id
            self.maxResults = maxResults
            self.mine = mine
            self.myRecentSubscribers = myRecentSubscribers
            self.mySubscribers = mySubscribers
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.order = order
            self.pageToken = pageToken
        }
    }
}

extension Google.YouTube.API.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]

        public init(part: [String]) {
            self.part = part
        }
    }
}

extension Google.YouTube.API.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.SubscriptionContentDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.SubscriptionSnippet?
        @Named("subscriberSnippet")
        public var subscriberSnippet: Google.YouTube.SubscriptionSubscriberSnippet?

        public init(
            contentDetails: Google.YouTube.SubscriptionContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            snippet: Google.YouTube.SubscriptionSnippet? = nil,
            subscriberSnippet: Google.YouTube.SubscriptionSubscriberSnippet? = nil
        ) {
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.snippet = snippet
            self.subscriberSnippet = subscriberSnippet
        }
    }
}

extension Google.YouTube.API.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Google.YouTube.API.Subscriptions.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case subscriptionOrderUnspecified
        case relevance
        case unread
        case alphabetical
    }
}
