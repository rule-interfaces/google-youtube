import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoStatsStatistics: Hashable, Sendable, JSON.Coded {
        @Named("viewCount")
        public var viewCount: String?
        @Named("likeCount")
        public var likeCount: String?
        @Named("commentCount")
        public var commentCount: String?

        public init(viewCount: String? = nil, likeCount: String? = nil, commentCount: String? = nil) {
            self.viewCount = viewCount
            self.likeCount = likeCount
            self.commentCount = commentCount
        }
    }
}
