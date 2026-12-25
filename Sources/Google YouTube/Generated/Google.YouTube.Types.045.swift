import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatMessageListResponse: Hashable, Sendable, JSON.Coded {
        @Named("activePollItem")
        public var activePollItem: Google.YouTube.LiveChatMessage?
        public var etag: String?
        @Named("eventId")
        public var eventId: String?
        public var items: [Google.YouTube.LiveChatMessage]?
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("offlineAt")
        public var offlineAt: String?
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?
        @Named("pollingIntervalMillis")
        public var pollingIntervalMillis: Int64?
        @Named("tokenPagination")
        public var tokenPagination: JSON?
        @Named("visitorId")
        public var visitorId: String?

        public init(
            activePollItem: Google.YouTube.LiveChatMessage? = nil,
            etag: String? = nil,
            eventId: String? = nil,
            items: [Google.YouTube.LiveChatMessage]? = nil,
            kind: String? = nil,
            nextPageToken: String? = nil,
            offlineAt: String? = nil,
            pageInfo: Google.YouTube.PageInfo? = nil,
            pollingIntervalMillis: Int64? = nil,
            tokenPagination: JSON? = nil,
            visitorId: String? = nil
        ) {
            self.activePollItem = activePollItem
            self.etag = etag
            self.eventId = eventId
            self.items = items
            self.kind = kind
            self.nextPageToken = nextPageToken
            self.offlineAt = offlineAt
            self.pageInfo = pageInfo
            self.pollingIntervalMillis = pollingIntervalMillis
            self.tokenPagination = tokenPagination
            self.visitorId = visitorId
        }
    }
}
