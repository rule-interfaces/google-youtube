import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoStatistics: Hashable, Sendable, JSON.Coded {
        @Named("likeCount")
        public var likeCount: String?
        @Named("dislikeCount")
        public var dislikeCount: String?
        @Named("favoriteCount")
        public var favoriteCount: String?
        @Named("viewCount")
        public var viewCount: String?
        @Named("commentCount")
        public var commentCount: String?

        public init(likeCount: String? = nil, dislikeCount: String? = nil, favoriteCount: String? = nil, viewCount: String? = nil, commentCount: String? = nil) {
            self.likeCount = likeCount
            self.dislikeCount = dislikeCount
            self.favoriteCount = favoriteCount
            self.viewCount = viewCount
            self.commentCount = commentCount
        }
    }
}
