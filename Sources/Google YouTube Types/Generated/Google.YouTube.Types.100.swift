public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSnippet: Hashable, Sendable, JSON.Coded {
        @Named("channelId")
        public var channelId: String?
        public var description: String?
        @Named("publishedAt")
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("resourceId")
        public var resourceId: Google.YouTube.ResourceId?
        public var thumbnails: Google.YouTube.ThumbnailDetails?
        public var title: String?

        public init(
            channelId: String? = nil,
            description: String? = nil,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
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
