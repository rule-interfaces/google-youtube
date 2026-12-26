import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSubscriberSnippet: Hashable, Sendable, JSON.Coded {
        @Named("channelId")
        public var channelId: String?
        public var description: String?
        public var thumbnails: Google.YouTube.ThumbnailDetails?
        public var title: String?

        public init(channelId: String? = nil, description: String? = nil, thumbnails: Google.YouTube.ThumbnailDetails? = nil, title: String? = nil) {
            self.channelId = channelId
            self.description = description
            self.thumbnails = thumbnails
            self.title = title
        }
    }
}
