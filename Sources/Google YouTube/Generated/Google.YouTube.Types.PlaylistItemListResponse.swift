import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistItemListResponse: Hashable, Sendable, JSON.Coded {
        @Named("visitorId")
        public var visitorId: String?
        public var items: [Google.YouTube.PlaylistItem]?
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?
        @Named("eventId")
        public var eventId: String?
        public var etag: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var kind: String?
        @Named("prevPageToken")
        public var prevPageToken: String?
        @Named("tokenPagination")
        public var tokenPagination: JSON?

        public init(
            visitorId: String? = nil,
            items: [Google.YouTube.PlaylistItem]? = nil,
            pageInfo: Google.YouTube.PageInfo? = nil,
            eventId: String? = nil,
            etag: String? = nil,
            nextPageToken: String? = nil,
            kind: String? = nil,
            prevPageToken: String? = nil,
            tokenPagination: JSON? = nil
        ) {
            self.visitorId = visitorId
            self.items = items
            self.pageInfo = pageInfo
            self.eventId = eventId
            self.etag = etag
            self.nextPageToken = nextPageToken
            self.kind = kind
            self.prevPageToken = prevPageToken
            self.tokenPagination = tokenPagination
        }
    }
}
