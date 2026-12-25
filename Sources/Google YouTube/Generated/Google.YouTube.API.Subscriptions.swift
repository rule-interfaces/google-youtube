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
        @Named("myRecentSubscribers")
        public var myRecentSubscribers: Bool?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var mine: Bool?
        public var id: [String]?
        public var order: Google.YouTube.API.Subscriptions.Request.GetQuery.Order?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        @Named("channelId")
        public var channelId: String?
        @Named("pageToken")
        public var pageToken: String?
        @Named("forChannelId")
        public var forChannelId: String?
        @Named("maxResults")
        public var maxResults: Int64?
        @Named("mySubscribers")
        public var mySubscribers: Bool?

        public init(
            part: [String],
            myRecentSubscribers: Bool? = nil,
            onBehalfOfContentOwner: String? = nil,
            mine: Bool? = nil,
            id: [String]? = nil,
            order: Google.YouTube.API.Subscriptions.Request.GetQuery.Order? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            channelId: String? = nil,
            pageToken: String? = nil,
            forChannelId: String? = nil,
            maxResults: Int64? = nil,
            mySubscribers: Bool? = nil
        ) {
            self.part = part
            self.myRecentSubscribers = myRecentSubscribers
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.mine = mine
            self.id = id
            self.order = order
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.channelId = channelId
            self.pageToken = pageToken
            self.forChannelId = forChannelId
            self.maxResults = maxResults
            self.mySubscribers = mySubscribers
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]

        public init(part: [String]) {
            self.part = part
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var snippet: Google.YouTube.SubscriptionSnippet?
        @Named("subscriberSnippet")
        public var subscriberSnippet: Google.YouTube.SubscriptionSubscriberSnippet?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.SubscriptionContentDetails?
        public var kind: String?
        public var etag: String?

        public init(
            id: String? = nil,
            snippet: Google.YouTube.SubscriptionSnippet? = nil,
            subscriberSnippet: Google.YouTube.SubscriptionSubscriberSnippet? = nil,
            contentDetails: Google.YouTube.SubscriptionContentDetails? = nil,
            kind: String? = nil,
            etag: String? = nil
        ) {
            self.id = id
            self.snippet = snippet
            self.subscriberSnippet = subscriberSnippet
            self.contentDetails = contentDetails
            self.kind = kind
            self.etag = etag
        }
    }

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
