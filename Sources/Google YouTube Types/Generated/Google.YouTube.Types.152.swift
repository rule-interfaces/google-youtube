public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Member: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var kind: String?
        public var snippet: Google.YouTube.MemberSnippet?

        public init(etag: String? = nil, kind: String? = nil, snippet: Google.YouTube.MemberSnippet? = nil) {
            self.etag = etag
            self.kind = kind
            self.snippet = snippet
        }
    }
}
