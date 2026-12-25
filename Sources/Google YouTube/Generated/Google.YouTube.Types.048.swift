import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatModeratorListResponse: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        @Named("eventId")
        public var eventId: String?
        public var items: [Google.YouTube.LiveChatModerator]?
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?
        @Named("prevPageToken")
        public var prevPageToken: String?
        @Named("tokenPagination")
        public var tokenPagination: JSON?
        @Named("visitorId")
        public var visitorId: String?

        public init(
            etag: String? = nil,
            eventId: String? = nil,
            items: [Google.YouTube.LiveChatModerator]? = nil,
            kind: String? = nil,
            nextPageToken: String? = nil,
            pageInfo: Google.YouTube.PageInfo? = nil,
            prevPageToken: String? = nil,
            tokenPagination: JSON? = nil,
            visitorId: String? = nil
        ) {
            self.etag = etag
            self.eventId = eventId
            self.items = items
            self.kind = kind
            self.nextPageToken = nextPageToken
            self.pageInfo = pageInfo
            self.prevPageToken = prevPageToken
            self.tokenPagination = tokenPagination
            self.visitorId = visitorId
        }
    }
}
