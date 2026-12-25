import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveStreamListResponse: Hashable, Sendable, JSON.Coded {
        @Named("prevPageToken")
        public var prevPageToken: String?
        public var items: [Google.YouTube.LiveStream]?
        @Named("visitorId")
        public var visitorId: String?
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?
        @Named("tokenPagination")
        public var tokenPagination: JSON?
        public var etag: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("eventId")
        public var eventId: String?
        public var kind: String?

        public init(
            prevPageToken: String? = nil,
            items: [Google.YouTube.LiveStream]? = nil,
            visitorId: String? = nil,
            pageInfo: Google.YouTube.PageInfo? = nil,
            tokenPagination: JSON? = nil,
            etag: String? = nil,
            nextPageToken: String? = nil,
            eventId: String? = nil,
            kind: String? = nil
        ) {
            self.prevPageToken = prevPageToken
            self.items = items
            self.visitorId = visitorId
            self.pageInfo = pageInfo
            self.tokenPagination = tokenPagination
            self.etag = etag
            self.nextPageToken = nextPageToken
            self.eventId = eventId
            self.kind = kind
        }
    }
}
