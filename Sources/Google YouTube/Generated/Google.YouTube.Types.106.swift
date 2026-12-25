import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoStatistics: Hashable, Sendable, JSON.Coded {
        @Named("commentCount")
        public var commentCount: String?
        @Named("dislikeCount")
        public var dislikeCount: String?
        @Named("favoriteCount")
        public var favoriteCount: String?
        @Named("likeCount")
        public var likeCount: String?
        @Named("viewCount")
        public var viewCount: String?

        public init(commentCount: String? = nil, dislikeCount: String? = nil, favoriteCount: String? = nil, likeCount: String? = nil, viewCount: String? = nil) {
            self.commentCount = commentCount
            self.dislikeCount = dislikeCount
            self.favoriteCount = favoriteCount
            self.likeCount = likeCount
            self.viewCount = viewCount
        }
    }
}
