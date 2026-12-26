public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResult: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var id: Google.YouTube.ResourceId?
        public var kind: String?
        public var snippet: Google.YouTube.SearchResultSnippet?

        public init(etag: String? = nil, id: Google.YouTube.ResourceId? = nil, kind: String? = nil, snippet: Google.YouTube.SearchResultSnippet? = nil) {
            self.etag = etag
            self.id = id
            self.kind = kind
            self.snippet = snippet
        }
    }
}
