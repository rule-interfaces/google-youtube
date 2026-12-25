import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Google.YouTube.Channel]?
        @Named("tokenPagination")
        public var tokenPagination: JSON?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("visitorId")
        public var visitorId: String?
        @Named("eventId")
        public var eventId: String?
        @Named("prevPageToken")
        public var prevPageToken: String?
        public var kind: String?
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?
        public var etag: String?

        public init(
            items: [Google.YouTube.Channel]? = nil,
            tokenPagination: JSON? = nil,
            nextPageToken: String? = nil,
            visitorId: String? = nil,
            eventId: String? = nil,
            prevPageToken: String? = nil,
            kind: String? = nil,
            pageInfo: Google.YouTube.PageInfo? = nil,
            etag: String? = nil
        ) {
            self.items = items
            self.tokenPagination = tokenPagination
            self.nextPageToken = nextPageToken
            self.visitorId = visitorId
            self.eventId = eventId
            self.prevPageToken = prevPageToken
            self.kind = kind
            self.pageInfo = pageInfo
            self.etag = etag
        }
    }
}
