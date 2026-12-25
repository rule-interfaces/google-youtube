import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveBroadcastSnippet: Hashable, Sendable, JSON.Coded {
        @Named("scheduledStartTime")
        public var scheduledStartTime: String?
        @Named("liveChatId")
        public var liveChatId: String?
        @Named("actualEndTime")
        public var actualEndTime: String?
        public var description: String?
        public var thumbnails: Google.YouTube.ThumbnailDetails?
        @Named("channelId")
        public var channelId: String?
        @Named("categoryId")
        public var categoryId: String?
        public var title: String?
        @Named("actualStartTime")
        public var actualStartTime: String?
        @Named("isDefaultBroadcast")
        public var isDefaultBroadcast: Bool?
        @Named("publishedAt")
        public var publishedAt: String?
        @Named("scheduledEndTime")
        public var scheduledEndTime: String?

        public init(
            scheduledStartTime: String? = nil,
            liveChatId: String? = nil,
            actualEndTime: String? = nil,
            description: String? = nil,
            thumbnails: Google.YouTube.ThumbnailDetails? = nil,
            channelId: String? = nil,
            categoryId: String? = nil,
            title: String? = nil,
            actualStartTime: String? = nil,
            isDefaultBroadcast: Bool? = nil,
            publishedAt: String? = nil,
            scheduledEndTime: String? = nil
        ) {
            self.scheduledStartTime = scheduledStartTime
            self.liveChatId = liveChatId
            self.actualEndTime = actualEndTime
            self.description = description
            self.thumbnails = thumbnails
            self.channelId = channelId
            self.categoryId = categoryId
            self.title = title
            self.actualStartTime = actualStartTime
            self.isDefaultBroadcast = isDefaultBroadcast
            self.publishedAt = publishedAt
            self.scheduledEndTime = scheduledEndTime
        }
    }
}
