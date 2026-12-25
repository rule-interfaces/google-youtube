import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct I18nLanguageListResponse: Hashable, Sendable, JSON.Coded {
        @Named("visitorId")
        public var visitorId: String?
        @Named("eventId")
        public var eventId: String?
        public var items: [Google.YouTube.I18nLanguage]?
        public var kind: String?
        public var etag: String?

        public init(visitorId: String? = nil, eventId: String? = nil, items: [Google.YouTube.I18nLanguage]? = nil, kind: String? = nil, etag: String? = nil) {
            self.visitorId = visitorId
            self.eventId = eventId
            self.items = items
            self.kind = kind
            self.etag = etag
        }
    }
}
