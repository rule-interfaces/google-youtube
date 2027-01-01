public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelStatistics: Hashable, Sendable, JSON.Coded {
        @Named("commentCount")
        public var commentCount: Coder::Coder.Text<UInt64>?
        @Named("hiddenSubscriberCount")
        public var hiddenSubscriberCount: Bool?
        @Named("subscriberCount")
        public var subscriberCount: Coder::Coder.Text<UInt64>?
        @Named("videoCount")
        public var videoCount: Coder::Coder.Text<UInt64>?
        @Named("viewCount")
        public var viewCount: Coder::Coder.Text<UInt64>?

        public init(
            commentCount: Coder::Coder.Text<UInt64>? = nil,
            hiddenSubscriberCount: Bool? = nil,
            subscriberCount: Coder::Coder.Text<UInt64>? = nil,
            videoCount: Coder::Coder.Text<UInt64>? = nil,
            viewCount: Coder::Coder.Text<UInt64>? = nil
        ) {
            self.commentCount = commentCount
            self.hiddenSubscriberCount = hiddenSubscriberCount
            self.subscriberCount = subscriberCount
            self.videoCount = videoCount
            self.viewCount = viewCount
        }
    }
}
