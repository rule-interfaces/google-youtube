import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoAbuseReportReasonListResponse: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        @Named("visitorId")
        public var visitorId: String?
        public var items: [Google.YouTube.VideoAbuseReportReason]?
        public var etag: String?
        @Named("eventId")
        public var eventId: String?

        public init(kind: String? = nil, visitorId: String? = nil, items: [Google.YouTube.VideoAbuseReportReason]? = nil, etag: String? = nil, eventId: String? = nil) {
            self.kind = kind
            self.visitorId = visitorId
            self.items = items
            self.etag = etag
            self.eventId = eventId
        }
    }
}
