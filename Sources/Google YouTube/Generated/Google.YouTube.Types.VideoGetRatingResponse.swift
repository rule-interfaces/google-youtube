import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoGetRatingResponse: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        public var items: [Google.YouTube.VideoRating]?
        public var etag: String?
        @Named("eventId")
        public var eventId: String?
        @Named("visitorId")
        public var visitorId: String?

        public init(kind: String? = nil, items: [Google.YouTube.VideoRating]? = nil, etag: String? = nil, eventId: String? = nil, visitorId: String? = nil) {
            self.kind = kind
            self.items = items
            self.etag = etag
            self.eventId = eventId
            self.visitorId = visitorId
        }
    }
}
