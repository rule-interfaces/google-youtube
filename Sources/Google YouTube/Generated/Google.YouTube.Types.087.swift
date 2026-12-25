import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoAbuseReportReasonListResponse: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        @Named("eventId")
        public var eventId: String?
        public var items: [Google.YouTube.VideoAbuseReportReason]?
        public var kind: String?
        @Named("visitorId")
        public var visitorId: String?

        public init(etag: String? = nil, eventId: String? = nil, items: [Google.YouTube.VideoAbuseReportReason]? = nil, kind: String? = nil, visitorId: String? = nil) {
            self.etag = etag
            self.eventId = eventId
            self.items = items
            self.kind = kind
            self.visitorId = visitorId
        }
    }
}
