import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveBroadcastListResponse: Hashable, Sendable, JSON.Coded {
        @Named("eventId")
        public var eventId: String?
        public var etag: String?
        public var kind: String?
        @Named("visitorId")
        public var visitorId: String?
        public var items: [Google.YouTube.LiveBroadcast]?
        @Named("prevPageToken")
        public var prevPageToken: String?
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("tokenPagination")
        public var tokenPagination: JSON?

        public init(
            eventId: String? = nil,
            etag: String? = nil,
            kind: String? = nil,
            visitorId: String? = nil,
            items: [Google.YouTube.LiveBroadcast]? = nil,
            prevPageToken: String? = nil,
            pageInfo: Google.YouTube.PageInfo? = nil,
            nextPageToken: String? = nil,
            tokenPagination: JSON? = nil
        ) {
            self.eventId = eventId
            self.etag = etag
            self.kind = kind
            self.visitorId = visitorId
            self.items = items
            self.prevPageToken = prevPageToken
            self.pageInfo = pageInfo
            self.nextPageToken = nextPageToken
            self.tokenPagination = tokenPagination
        }
    }
}
