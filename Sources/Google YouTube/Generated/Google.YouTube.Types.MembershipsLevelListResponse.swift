import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembershipsLevelListResponse: Hashable, Sendable, JSON.Coded {
        @Named("visitorId")
        public var visitorId: String?
        public var etag: String?
        public var kind: String?
        @Named("eventId")
        public var eventId: String?
        public var items: [Google.YouTube.MembershipsLevel]?

        public init(visitorId: String? = nil, etag: String? = nil, kind: String? = nil, eventId: String? = nil, items: [Google.YouTube.MembershipsLevel]? = nil) {
            self.visitorId = visitorId
            self.etag = etag
            self.kind = kind
            self.eventId = eventId
            self.items = items
        }
    }
}
