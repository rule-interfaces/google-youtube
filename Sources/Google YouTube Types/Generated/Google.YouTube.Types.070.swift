import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatMessage: Hashable, Sendable, JSON.Coded {
        @Named("authorDetails")
        public var authorDetails: Google.YouTube.LiveChatMessageAuthorDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.LiveChatMessageSnippet?

        @inline(never)
        public init(
            authorDetails: Google.YouTube.LiveChatMessageAuthorDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            snippet: Google.YouTube.LiveChatMessageSnippet? = nil
        ) {
            self.authorDetails = authorDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.snippet = snippet
        }
    }
}
