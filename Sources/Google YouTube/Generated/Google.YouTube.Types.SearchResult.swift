public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResult: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        public var id: Google.YouTube.ResourceId?
        public var snippet: Google.YouTube.SearchResultSnippet?
        public var etag: String?

        public init(kind: String? = nil, id: Google.YouTube.ResourceId? = nil, snippet: Google.YouTube.SearchResultSnippet? = nil, etag: String? = nil) {
            self.kind = kind
            self.id = id
            self.snippet = snippet
            self.etag = etag
        }
    }
}
