import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatMessage: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var snippet: Google.YouTube.LiveChatMessageSnippet?
        public var kind: String?
        public var id: String?
        @Named("authorDetails")
        public var authorDetails: Google.YouTube.LiveChatMessageAuthorDetails?

        public init(
            etag: String? = nil,
            snippet: Google.YouTube.LiveChatMessageSnippet? = nil,
            kind: String? = nil,
            id: String? = nil,
            authorDetails: Google.YouTube.LiveChatMessageAuthorDetails? = nil
        ) {
            self.etag = etag
            self.snippet = snippet
            self.kind = kind
            self.id = id
            self.authorDetails = authorDetails
        }
    }
}
