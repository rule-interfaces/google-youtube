import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveBroadcastSnippet: Hashable, Sendable, JSON.Coded {
        @Named("actualEndTime")
        public var actualEndTime: String?
        @Named("actualStartTime")
        public var actualStartTime: String?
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
        public var publishedAt: String?
        @Named("scheduledEndTime")
        public var scheduledEndTime: String?
        @Named("scheduledStartTime")
        public var scheduledStartTime: String?
        public var thumbnails: Google.YouTube.ThumbnailDetails?
        public var title: String?

        public init(
            actualEndTime: String? = nil,
            actualStartTime: String? = nil,
            categoryId: String? = nil,
            channelId: String? = nil,
            description: String? = nil,
            isDefaultBroadcast: Bool? = nil,
            liveChatId: String? = nil,
            publishedAt: String? = nil,
            scheduledEndTime: String? = nil,
            scheduledStartTime: String? = nil,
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
