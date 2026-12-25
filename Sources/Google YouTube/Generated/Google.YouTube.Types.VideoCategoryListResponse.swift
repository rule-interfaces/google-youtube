import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoCategoryListResponse: Hashable, Sendable, JSON.Coded {
        @Named("tokenPagination")
        public var tokenPagination: JSON?
        @Named("prevPageToken")
        public var prevPageToken: String?
        public var items: [Google.YouTube.VideoCategory]?
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("eventId")
        public var eventId: String?
        public var etag: String?
        @Named("visitorId")
        public var visitorId: String?

        public init(
            tokenPagination: JSON? = nil,
            prevPageToken: String? = nil,
            items: [Google.YouTube.VideoCategory]? = nil,
            pageInfo: Google.YouTube.PageInfo? = nil,
            kind: String? = nil,
            nextPageToken: String? = nil,
            eventId: String? = nil,
            etag: String? = nil,
            visitorId: String? = nil
        ) {
            self.tokenPagination = tokenPagination
            self.prevPageToken = prevPageToken
            self.items = items
            self.pageInfo = pageInfo
            self.kind = kind
            self.nextPageToken = nextPageToken
            self.eventId = eventId
            self.etag = etag
            self.visitorId = visitorId
        }
    }
}
