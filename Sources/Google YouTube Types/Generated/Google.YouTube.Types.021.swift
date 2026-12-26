import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelStatistics: Hashable, Sendable, JSON.Coded {
        @Named("commentCount")
        public var commentCount: String?
        @Named("hiddenSubscriberCount")
        public var hiddenSubscriberCount: Bool?
        @Named("subscriberCount")
        public var subscriberCount: String?
        @Named("videoCount")
        public var videoCount: String?
        @Named("viewCount")
        public var viewCount: String?

        public init(commentCount: String? = nil, hiddenSubscriberCount: Bool? = nil, subscriberCount: String? = nil, videoCount: String? = nil, viewCount: String? = nil) {
            self.commentCount = commentCount
            self.hiddenSubscriberCount = hiddenSubscriberCount
            self.subscriberCount = subscriberCount
            self.videoCount = videoCount
            self.viewCount = viewCount
        }
    }
}
