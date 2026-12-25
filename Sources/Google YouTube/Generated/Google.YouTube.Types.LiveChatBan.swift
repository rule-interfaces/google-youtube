public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatBan: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var snippet: Google.YouTube.LiveChatBanSnippet?
        public var kind: String?
        public var id: String?

        public init(etag: String? = nil, snippet: Google.YouTube.LiveChatBanSnippet? = nil, kind: String? = nil, id: String? = nil) {
            self.etag = etag
            self.snippet = snippet
            self.kind = kind
            self.id = id
        }
    }
}
