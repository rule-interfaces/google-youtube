public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Comment: Hashable, Sendable, JSON.Coded {
        public var snippet: Google.YouTube.CommentSnippet?
        public var etag: String?
        public var kind: String?
        public var id: String?

        public init(snippet: Google.YouTube.CommentSnippet? = nil, etag: String? = nil, kind: String? = nil, id: String? = nil) {
            self.snippet = snippet
            self.etag = etag
            self.kind = kind
            self.id = id
        }
    }
}
