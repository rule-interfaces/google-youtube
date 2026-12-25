import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Google.YouTube.Subscription]?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?
        @Named("tokenPagination")
        public var tokenPagination: JSON?
        public var etag: String?
        @Named("eventId")
        public var eventId: String?
        @Named("prevPageToken")
        public var prevPageToken: String?
        @Named("visitorId")
        public var visitorId: String?
        public var kind: String?

        public init(
            items: [Google.YouTube.Subscription]? = nil,
            nextPageToken: String? = nil,
            pageInfo: Google.YouTube.PageInfo? = nil,
            tokenPagination: JSON? = nil,
            etag: String? = nil,
            eventId: String? = nil,
            prevPageToken: String? = nil,
            visitorId: String? = nil,
            kind: String? = nil
        ) {
            self.items = items
            self.nextPageToken = nextPageToken
            self.pageInfo = pageInfo
            self.tokenPagination = tokenPagination
            self.etag = etag
            self.eventId = eventId
            self.prevPageToken = prevPageToken
            self.visitorId = visitorId
            self.kind = kind
        }
    }
}
