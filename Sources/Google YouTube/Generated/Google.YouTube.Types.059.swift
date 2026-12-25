public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistImage: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.PlaylistImageSnippet?

        public init(id: String? = nil, kind: String? = nil, snippet: Google.YouTube.PlaylistImageSnippet? = nil) {
            self.id = id
            self.kind = kind
            self.snippet = snippet
        }
    }
}
