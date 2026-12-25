import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchListResponse: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        @Named("tokenPagination")
        public var tokenPagination: JSON?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var kind: String?
        @Named("visitorId")
        public var visitorId: String?
        public var items: [Google.YouTube.SearchResult]?
        @Named("eventId")
        public var eventId: String?
        @Named("prevPageToken")
        public var prevPageToken: String?
        @Named("regionCode")
        public var regionCode: String?
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?

        public init(
            etag: String? = nil,
            tokenPagination: JSON? = nil,
            nextPageToken: String? = nil,
            kind: String? = nil,
            visitorId: String? = nil,
            items: [Google.YouTube.SearchResult]? = nil,
            eventId: String? = nil,
            prevPageToken: String? = nil,
            regionCode: String? = nil,
            pageInfo: Google.YouTube.PageInfo? = nil
        ) {
            self.etag = etag
            self.tokenPagination = tokenPagination
            self.nextPageToken = nextPageToken
            self.kind = kind
            self.visitorId = visitorId
            self.items = items
            self.eventId = eventId
            self.prevPageToken = prevPageToken
            self.regionCode = regionCode
            self.pageInfo = pageInfo
        }
    }
}
