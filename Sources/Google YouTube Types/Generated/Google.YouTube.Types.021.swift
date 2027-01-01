public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoStatistics: Hashable, Sendable, JSON.Coded {
        @Named("commentCount")
        public var commentCount: Coder::Coder.Text<UInt64>?
        @Named("dislikeCount")
        public var dislikeCount: Coder::Coder.Text<UInt64>?
        @Named("favoriteCount")
        public var favoriteCount: Coder::Coder.Text<UInt64>?
        @Named("likeCount")
        public var likeCount: Coder::Coder.Text<UInt64>?
        @Named("viewCount")
        public var viewCount: Coder::Coder.Text<UInt64>?

        public init(
            commentCount: Coder::Coder.Text<UInt64>? = nil,
            dislikeCount: Coder::Coder.Text<UInt64>? = nil,
            favoriteCount: Coder::Coder.Text<UInt64>? = nil,
            likeCount: Coder::Coder.Text<UInt64>? = nil,
            viewCount: Coder::Coder.Text<UInt64>? = nil
        ) {
            self.commentCount = commentCount
            self.dislikeCount = dislikeCount
            self.favoriteCount = favoriteCount
            self.likeCount = likeCount
            self.viewCount = viewCount
        }
    }
}
