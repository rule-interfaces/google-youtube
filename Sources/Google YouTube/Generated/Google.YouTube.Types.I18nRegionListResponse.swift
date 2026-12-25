import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct I18nRegionListResponse: Hashable, Sendable, JSON.Coded {
        @Named("eventId")
        public var eventId: String?
        public var items: [Google.YouTube.I18nRegion]?
        public var kind: String?
        @Named("visitorId")
        public var visitorId: String?
        public var etag: String?

        public init(eventId: String? = nil, items: [Google.YouTube.I18nRegion]? = nil, kind: String? = nil, visitorId: String? = nil, etag: String? = nil) {
            self.eventId = eventId
            self.items = items
            self.kind = kind
            self.visitorId = visitorId
            self.etag = etag
        }
    }
}
