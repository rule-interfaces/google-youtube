import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommentThreadListResponse: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        @Named("visitorId")
        public var visitorId: String?
        @Named("eventId")
        public var eventId: String?
        public var kind: String?
        public var items: [Google.YouTube.CommentThread]?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?
        @Named("tokenPagination")
        public var tokenPagination: JSON?

        public init(
            etag: String? = nil,
            visitorId: String? = nil,
            eventId: String? = nil,
            kind: String? = nil,
            items: [Google.YouTube.CommentThread]? = nil,
            nextPageToken: String? = nil,
            pageInfo: Google.YouTube.PageInfo? = nil,
            tokenPagination: JSON? = nil
        ) {
            self.etag = etag
            self.visitorId = visitorId
            self.eventId = eventId
            self.kind = kind
            self.items = items
            self.nextPageToken = nextPageToken
            self.pageInfo = pageInfo
            self.tokenPagination = tokenPagination
        }
    }
}
