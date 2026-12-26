public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommentThread: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var replies: Google.YouTube.CommentThreadReplies?
        public var snippet: Google.YouTube.CommentThreadSnippet?

        public init(etag: String? = nil, id: String? = nil, kind: String? = nil, replies: Google.YouTube.CommentThreadReplies? = nil, snippet: Google.YouTube.CommentThreadSnippet? = nil) {
            self.etag = etag
            self.id = id
            self.kind = kind
            self.replies = replies
            self.snippet = snippet
        }
    }
}
