import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelStatistics: Hashable, Sendable, JSON.Coded {
        @Named("commentCount")
        public var commentCount: String?
        @Named("subscriberCount")
        public var subscriberCount: String?
        @Named("viewCount")
        public var viewCount: String?
        @Named("videoCount")
        public var videoCount: String?
        @Named("hiddenSubscriberCount")
        public var hiddenSubscriberCount: Bool?

        public init(commentCount: String? = nil, subscriberCount: String? = nil, viewCount: String? = nil, videoCount: String? = nil, hiddenSubscriberCount: Bool? = nil) {
            self.commentCount = commentCount
            self.subscriberCount = subscriberCount
            self.viewCount = viewCount
            self.videoCount = videoCount
            self.hiddenSubscriberCount = hiddenSubscriberCount
        }
    }
}
