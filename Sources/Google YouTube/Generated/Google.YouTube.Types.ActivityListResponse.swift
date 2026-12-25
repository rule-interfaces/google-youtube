import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityListResponse: Hashable, Sendable, JSON.Coded {
        @Named("eventId")
        public var eventId: String?
        public var etag: String?
        public var items: [Google.YouTube.Activity]?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var kind: String?
        @Named("visitorId")
        public var visitorId: String?
        @Named("tokenPagination")
        public var tokenPagination: JSON?
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?
        @Named("prevPageToken")
        public var prevPageToken: String?

        public init(
            eventId: String? = nil,
            etag: String? = nil,
            items: [Google.YouTube.Activity]? = nil,
            nextPageToken: String? = nil,
            kind: String? = nil,
            visitorId: String? = nil,
            tokenPagination: JSON? = nil,
            pageInfo: Google.YouTube.PageInfo? = nil,
            prevPageToken: String? = nil
        ) {
            self.eventId = eventId
            self.etag = etag
            self.items = items
            self.nextPageToken = nextPageToken
            self.kind = kind
            self.visitorId = visitorId
            self.tokenPagination = tokenPagination
            self.pageInfo = pageInfo
            self.prevPageToken = prevPageToken
        }
    }
}
