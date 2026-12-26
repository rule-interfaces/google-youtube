public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommentThreadReplies: Hashable, Sendable, JSON.Coded {
        public var comments: [Google.YouTube.Comment]?

        public init(comments: [Google.YouTube.Comment]? = nil) {
            self.comments = comments
        }
    }
}
