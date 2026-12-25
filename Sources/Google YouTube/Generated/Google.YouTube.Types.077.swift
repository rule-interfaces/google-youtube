import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSnippet: Hashable, Sendable, JSON.Coded {
        @Named("channelId")
        public var channelId: String?
        public var description: String?
        @Named("publishedAt")
        public var publishedAt: String?
        @Named("resourceId")
        public var resourceId: Google.YouTube.ResourceId?
        public var thumbnails: Google.YouTube.ThumbnailDetails?
        public var title: String?

        public init(
            channelId: String? = nil,
            description: String? = nil,
            publishedAt: String? = nil,
            resourceId: Google.YouTube.ResourceId? = nil,
            thumbnails: Google.YouTube.ThumbnailDetails? = nil,
            title: String? = nil
        ) {
            self.channelId = channelId
            self.description = description
            self.publishedAt = publishedAt
            self.resourceId = resourceId
            self.thumbnails = thumbnails
            self.title = title
        }
    }
}
