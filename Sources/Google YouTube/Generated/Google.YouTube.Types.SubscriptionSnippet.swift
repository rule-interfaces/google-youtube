import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSnippet: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("channelId")
        public var channelId: String?
        @Named("resourceId")
        public var resourceId: Google.YouTube.ResourceId?
        @Named("publishedAt")
        public var publishedAt: String?
        public var title: String?
        public var thumbnails: Google.YouTube.ThumbnailDetails?

        public init(
            description: String? = nil,
            channelId: String? = nil,
            resourceId: Google.YouTube.ResourceId? = nil,
            publishedAt: String? = nil,
            title: String? = nil,
            thumbnails: Google.YouTube.ThumbnailDetails? = nil
        ) {
            self.description = description
            self.channelId = channelId
            self.resourceId = resourceId
            self.publishedAt = publishedAt
            self.title = title
            self.thumbnails = thumbnails
        }
    }
}
