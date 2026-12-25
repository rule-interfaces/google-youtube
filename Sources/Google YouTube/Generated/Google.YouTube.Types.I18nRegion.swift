public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct I18nRegion: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        public var etag: String?
        public var id: String?
        public var snippet: Google.YouTube.I18nRegionSnippet?

        public init(kind: String? = nil, etag: String? = nil, id: String? = nil, snippet: Google.YouTube.I18nRegionSnippet? = nil) {
            self.kind = kind
            self.etag = etag
            self.id = id
            self.snippet = snippet
        }
    }
}
