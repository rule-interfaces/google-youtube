public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistItemSnippet: Hashable, Sendable, JSON.Coded {
        @Named("channelId")
        public var channelId: String?
        @Named("channelTitle")
        public var channelTitle: String?
        public var description: String?
        @Named("playlistId")
        public var playlistId: String?
        public var position: UInt32?
        @Named("publishedAt")
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("resourceId")
        public var resourceId: Google.YouTube.ResourceId?
        public var thumbnails: Google.YouTube.ThumbnailDetails?
        public var title: String?
        @Named("videoOwnerChannelId")
        public var videoOwnerChannelId: String?
        @Named("videoOwnerChannelTitle")
        public var videoOwnerChannelTitle: String?

        public init(
            channelId: String? = nil,
            channelTitle: String? = nil,
            description: String? = nil,
            playlistId: String? = nil,
            position: UInt32? = nil,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resourceId: Google.YouTube.ResourceId? = nil,
            thumbnails: Google.YouTube.ThumbnailDetails? = nil,
            title: String? = nil,
            videoOwnerChannelId: String? = nil,
            videoOwnerChannelTitle: String? = nil
        ) {
            self.channelId = channelId
            self.channelTitle = channelTitle
            self.description = description
            self.playlistId = playlistId
            self.position = position
            self.publishedAt = publishedAt
            self.resourceId = resourceId
            self.thumbnails = thumbnails
            self.title = title
            self.videoOwnerChannelId = videoOwnerChannelId
            self.videoOwnerChannelTitle = videoOwnerChannelTitle
        }
    }
}
