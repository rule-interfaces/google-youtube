import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Google.YouTube.Playlist]?
        @Named("eventId")
        public var eventId: String?
        @Named("prevPageToken")
        public var prevPageToken: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("tokenPagination")
        public var tokenPagination: JSON?
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?
        public var etag: String?
        public var kind: String?
        @Named("visitorId")
        public var visitorId: String?

        public init(
            items: [Google.YouTube.Playlist]? = nil,
            eventId: String? = nil,
            prevPageToken: String? = nil,
            nextPageToken: String? = nil,
            tokenPagination: JSON? = nil,
            pageInfo: Google.YouTube.PageInfo? = nil,
            etag: String? = nil,
            kind: String? = nil,
            visitorId: String? = nil
        ) {
            self.items = items
            self.eventId = eventId
            self.prevPageToken = prevPageToken
            self.nextPageToken = nextPageToken
            self.tokenPagination = tokenPagination
            self.pageInfo = pageInfo
            self.etag = etag
            self.kind = kind
            self.visitorId = visitorId
        }
    }
}
