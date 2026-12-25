import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatMessageListResponse: Hashable, Sendable, JSON.Coded {
        @Named("tokenPagination")
        public var tokenPagination: JSON?
        @Named("eventId")
        public var eventId: String?
        @Named("pollingIntervalMillis")
        public var pollingIntervalMillis: Int64?
        @Named("activePollItem")
        public var activePollItem: Google.YouTube.LiveChatMessage?
        public var items: [Google.YouTube.LiveChatMessage]?
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?
        @Named("offlineAt")
        public var offlineAt: String?
        @Named("visitorId")
        public var visitorId: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var etag: String?
        public var kind: String?

        public init(
            tokenPagination: JSON? = nil,
            eventId: String? = nil,
            pollingIntervalMillis: Int64? = nil,
            activePollItem: Google.YouTube.LiveChatMessage? = nil,
            items: [Google.YouTube.LiveChatMessage]? = nil,
            pageInfo: Google.YouTube.PageInfo? = nil,
            offlineAt: String? = nil,
            visitorId: String? = nil,
            nextPageToken: String? = nil,
            etag: String? = nil,
            kind: String? = nil
        ) {
            self.tokenPagination = tokenPagination
            self.eventId = eventId
            self.pollingIntervalMillis = pollingIntervalMillis
            self.activePollItem = activePollItem
            self.items = items
            self.pageInfo = pageInfo
            self.offlineAt = offlineAt
            self.visitorId = visitorId
            self.nextPageToken = nextPageToken
            self.etag = etag
            self.kind = kind
        }
    }
}
