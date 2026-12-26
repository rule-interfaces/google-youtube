public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoStatsStatistics: Hashable, Sendable, JSON.Coded {
        @Named("commentCount")
        public var commentCount: Coder::Coder.Text<Int64>?
        @Named("likeCount")
        public var likeCount: Coder::Coder.Text<Int64>?
        @Named("viewCount")
        public var viewCount: Coder::Coder.Text<Int64>?

        public init(commentCount: Coder::Coder.Text<Int64>? = nil, likeCount: Coder::Coder.Text<Int64>? = nil, viewCount: Coder::Coder.Text<Int64>? = nil) {
            self.commentCount = commentCount
            self.likeCount = likeCount
            self.viewCount = viewCount
        }
    }
}
