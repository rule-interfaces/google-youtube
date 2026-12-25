public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoCategory: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        public var id: String?
        public var etag: String?
        public var snippet: Google.YouTube.VideoCategorySnippet?

        public init(kind: String? = nil, id: String? = nil, etag: String? = nil, snippet: Google.YouTube.VideoCategorySnippet? = nil) {
            self.kind = kind
            self.id = id
            self.etag = etag
            self.snippet = snippet
        }
    }
}
