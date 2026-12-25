import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommentListResponse: Hashable, Sendable, JSON.Coded {
        @Named("visitorId")
        public var visitorId: String?
        public var kind: String?
        public var etag: String?
        @Named("eventId")
        public var eventId: String?
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?
        @Named("tokenPagination")
        public var tokenPagination: JSON?
        public var items: [Google.YouTube.Comment]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(
            visitorId: String? = nil,
            kind: String? = nil,
            etag: String? = nil,
            eventId: String? = nil,
            pageInfo: Google.YouTube.PageInfo? = nil,
            tokenPagination: JSON? = nil,
            items: [Google.YouTube.Comment]? = nil,
            nextPageToken: String? = nil
        ) {
            self.visitorId = visitorId
            self.kind = kind
            self.etag = etag
            self.eventId = eventId
            self.pageInfo = pageInfo
            self.tokenPagination = tokenPagination
            self.items = items
            self.nextPageToken = nextPageToken
        }
    }
}
