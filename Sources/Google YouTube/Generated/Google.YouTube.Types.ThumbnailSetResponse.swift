import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThumbnailSetResponse: Hashable, Sendable, JSON.Coded {
        @Named("eventId")
        public var eventId: String?
        public var items: [Google.YouTube.ThumbnailDetails]?
        public var etag: String?
        @Named("visitorId")
        public var visitorId: String?
        public var kind: String?

        public init(eventId: String? = nil, items: [Google.YouTube.ThumbnailDetails]? = nil, etag: String? = nil, visitorId: String? = nil, kind: String? = nil) {
            self.eventId = eventId
            self.items = items
            self.etag = etag
            self.visitorId = visitorId
            self.kind = kind
        }
    }
}
