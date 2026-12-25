public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatModerator: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var id: String?
        public var snippet: Google.YouTube.LiveChatModeratorSnippet?
        public var kind: String?

        public init(etag: String? = nil, id: String? = nil, snippet: Google.YouTube.LiveChatModeratorSnippet? = nil, kind: String? = nil) {
            self.etag = etag
            self.id = id
            self.snippet = snippet
            self.kind = kind
        }
    }
}
