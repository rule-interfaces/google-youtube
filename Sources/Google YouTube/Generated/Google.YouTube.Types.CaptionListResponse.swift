import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptionListResponse: Hashable, Sendable, JSON.Coded {
        @Named("eventId")
        public var eventId: String?
        @Named("visitorId")
        public var visitorId: String?
        public var kind: String?
        public var items: [Google.YouTube.Caption]?
        public var etag: String?

        public init(eventId: String? = nil, visitorId: String? = nil, kind: String? = nil, items: [Google.YouTube.Caption]? = nil, etag: String? = nil) {
            self.eventId = eventId
            self.visitorId = visitorId
            self.kind = kind
            self.items = items
            self.etag = etag
        }
    }
}
