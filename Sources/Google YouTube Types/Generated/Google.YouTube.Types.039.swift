public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveBroadcastSnippet: Hashable, Sendable, JSON.Coded {
        @Named("actualEndTime")
        public var actualEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("actualStartTime")
        public var actualStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("categoryId")
        public var categoryId: String?
        @Named("channelId")
        public var channelId: String?
        public var description: String?
        @Named("isDefaultBroadcast")
        public var isDefaultBroadcast: Bool?
        @Named("liveChatId")
        public var liveChatId: String?
        @Named("publishedAt")
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("scheduledEndTime")
        public var scheduledEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("scheduledStartTime")
        public var scheduledStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var thumbnails: Google.YouTube.ThumbnailDetails?
        public var title: String?

        public init(
            actualEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            actualStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            categoryId: String? = nil,
            channelId: String? = nil,
            description: String? = nil,
            isDefaultBroadcast: Bool? = nil,
            liveChatId: String? = nil,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scheduledEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scheduledStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            thumbnails: Google.YouTube.ThumbnailDetails? = nil,
            title: String? = nil
        ) {
            self.actualEndTime = actualEndTime
            self.actualStartTime = actualStartTime
            self.categoryId = categoryId
            self.channelId = channelId
            self.description = description
            self.isDefaultBroadcast = isDefaultBroadcast
            self.liveChatId = liveChatId
            self.publishedAt = publishedAt
            self.scheduledEndTime = scheduledEndTime
            self.scheduledStartTime = scheduledStartTime
            self.thumbnails = thumbnails
            self.title = title
        }
    }
}
