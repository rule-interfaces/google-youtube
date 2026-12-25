import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatModeratorListResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("visitorId")
        public var visitorId: String?
        @Named("eventId")
        public var eventId: String?
        public var kind: String?
        public var items: [Google.YouTube.LiveChatModerator]?
        public var etag: String?
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?
        @Named("tokenPagination")
        public var tokenPagination: JSON?
        @Named("prevPageToken")
        public var prevPageToken: String?

        public init(
            nextPageToken: String? = nil,
            visitorId: String? = nil,
            eventId: String? = nil,
            kind: String? = nil,
            items: [Google.YouTube.LiveChatModerator]? = nil,
            etag: String? = nil,
            pageInfo: Google.YouTube.PageInfo? = nil,
            tokenPagination: JSON? = nil,
            prevPageToken: String? = nil
        ) {
            self.nextPageToken = nextPageToken
            self.visitorId = visitorId
            self.eventId = eventId
            self.kind = kind
            self.items = items
            self.etag = etag
            self.pageInfo = pageInfo
            self.tokenPagination = tokenPagination
            self.prevPageToken = prevPageToken
        }
    }
}
