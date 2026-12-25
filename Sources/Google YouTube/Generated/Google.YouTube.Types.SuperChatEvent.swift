public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuperChatEvent: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var snippet: Google.YouTube.SuperChatEventSnippet?
        public var id: String?
        public var kind: String?

        public init(etag: String? = nil, snippet: Google.YouTube.SuperChatEventSnippet? = nil, id: String? = nil, kind: String? = nil) {
            self.etag = etag
            self.snippet = snippet
            self.id = id
            self.kind = kind
        }
    }
}
