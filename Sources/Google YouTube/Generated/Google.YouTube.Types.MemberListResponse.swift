import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberListResponse: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        @Named("eventId")
        public var eventId: String?
        @Named("tokenPagination")
        public var tokenPagination: JSON?
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var kind: String?
        @Named("visitorId")
        public var visitorId: String?
        public var items: [Google.YouTube.Member]?

        public init(
            etag: String? = nil,
            eventId: String? = nil,
            tokenPagination: JSON? = nil,
            pageInfo: Google.YouTube.PageInfo? = nil,
            nextPageToken: String? = nil,
            kind: String? = nil,
            visitorId: String? = nil,
            items: [Google.YouTube.Member]? = nil
        ) {
            self.etag = etag
            self.eventId = eventId
            self.tokenPagination = tokenPagination
            self.pageInfo = pageInfo
            self.nextPageToken = nextPageToken
            self.kind = kind
            self.visitorId = visitorId
            self.items = items
        }
    }
}
