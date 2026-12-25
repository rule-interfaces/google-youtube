public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembershipsLevel: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        public var snippet: Google.YouTube.MembershipsLevelSnippet?
        public var id: String?
        public var etag: String?

        public init(kind: String? = nil, snippet: Google.YouTube.MembershipsLevelSnippet? = nil, id: String? = nil, etag: String? = nil) {
            self.kind = kind
            self.snippet = snippet
            self.id = id
            self.etag = etag
        }
    }
}
