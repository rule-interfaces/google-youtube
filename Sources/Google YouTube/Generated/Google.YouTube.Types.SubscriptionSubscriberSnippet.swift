import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSubscriberSnippet: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var thumbnails: Google.YouTube.ThumbnailDetails?
        public var title: String?
        @Named("channelId")
        public var channelId: String?

        public init(description: String? = nil, thumbnails: Google.YouTube.ThumbnailDetails? = nil, title: String? = nil, channelId: String? = nil) {
            self.description = description
            self.thumbnails = thumbnails
            self.title = title
            self.channelId = channelId
        }
    }
}
