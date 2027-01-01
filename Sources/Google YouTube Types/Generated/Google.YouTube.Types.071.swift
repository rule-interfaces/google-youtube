public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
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
        public var offlineAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?
        @Named("pollingIntervalMillis")
        public var pollingIntervalMillis: UInt32?
        @Named("tokenPagination")
        public var tokenPagination: JSON?
        @Named("visitorId")
        public var visitorId: String?

        @inline(never)
        public init(
            activePollItem: Google.YouTube.LiveChatMessage? = nil,
            etag: String? = nil,
            eventId: String? = nil,
            items: [Google.YouTube.LiveChatMessage]? = nil,
            kind: String? = nil,
            nextPageToken: String? = nil,
            offlineAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageInfo: Google.YouTube.PageInfo? = nil,
            pollingIntervalMillis: UInt32? = nil,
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
