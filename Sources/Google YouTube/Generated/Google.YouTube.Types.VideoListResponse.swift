import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoListResponse: Hashable, Sendable, JSON.Coded {
        @Named("tokenPagination")
        public var tokenPagination: JSON?
        public var kind: String?
        public var items: [Google.YouTube.Video]?
        @Named("eventId")
        public var eventId: String?
        public var etag: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("visitorId")
        public var visitorId: String?
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?
        @Named("prevPageToken")
        public var prevPageToken: String?

        public init(
            tokenPagination: JSON? = nil,
            kind: String? = nil,
            items: [Google.YouTube.Video]? = nil,
            eventId: String? = nil,
            etag: String? = nil,
            nextPageToken: String? = nil,
            visitorId: String? = nil,
            pageInfo: Google.YouTube.PageInfo? = nil,
            prevPageToken: String? = nil
        ) {
            self.tokenPagination = tokenPagination
            self.kind = kind
            self.items = items
            self.eventId = eventId
            self.etag = etag
            self.nextPageToken = nextPageToken
            self.visitorId = visitorId
            self.pageInfo = pageInfo
            self.prevPageToken = prevPageToken
        }
    }
}
