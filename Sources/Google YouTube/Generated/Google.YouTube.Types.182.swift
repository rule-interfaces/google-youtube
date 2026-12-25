import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoStatsStatistics: Hashable, Sendable, JSON.Coded {
        @Named("commentCount")
        public var commentCount: String?
        @Named("likeCount")
        public var likeCount: String?
        @Named("viewCount")
        public var viewCount: String?

        public init(commentCount: String? = nil, likeCount: String? = nil, viewCount: String? = nil) {
            self.commentCount = commentCount
            self.likeCount = likeCount
            self.viewCount = viewCount
        }
    }
}
