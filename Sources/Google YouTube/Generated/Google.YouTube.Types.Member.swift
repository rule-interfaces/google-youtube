public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Member: Hashable, Sendable, JSON.Coded {
        public var snippet: Google.YouTube.MemberSnippet?
        public var etag: String?
        public var kind: String?

        public init(snippet: Google.YouTube.MemberSnippet? = nil, etag: String? = nil, kind: String? = nil) {
            self.snippet = snippet
            self.etag = etag
            self.kind = kind
        }
    }
}
