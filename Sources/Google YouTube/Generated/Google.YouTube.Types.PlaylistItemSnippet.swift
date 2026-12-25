import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistItemSnippet: Hashable, Sendable, JSON.Coded {
        @Named("publishedAt")
        public var publishedAt: String?
        public var title: String?
        @Named("channelId")
        public var channelId: String?
        public var thumbnails: Google.YouTube.ThumbnailDetails?
        @Named("resourceId")
        public var resourceId: Google.YouTube.ResourceId?
        public var position: Int64?
        @Named("channelTitle")
        public var channelTitle: String?
        @Named("videoOwnerChannelId")
        public var videoOwnerChannelId: String?
        public var description: String?
        @Named("playlistId")
        public var playlistId: String?
        @Named("videoOwnerChannelTitle")
        public var videoOwnerChannelTitle: String?

        public init(
            publishedAt: String? = nil,
            title: String? = nil,
            channelId: String? = nil,
            thumbnails: Google.YouTube.ThumbnailDetails? = nil,
            resourceId: Google.YouTube.ResourceId? = nil,
            position: Int64? = nil,
            channelTitle: String? = nil,
            videoOwnerChannelId: String? = nil,
            description: String? = nil,
            playlistId: String? = nil,
            videoOwnerChannelTitle: String? = nil
        ) {
            self.publishedAt = publishedAt
            self.title = title
            self.channelId = channelId
            self.thumbnails = thumbnails
            self.resourceId = resourceId
            self.position = position
            self.channelTitle = channelTitle
            self.videoOwnerChannelId = videoOwnerChannelId
            self.description = description
            self.playlistId = playlistId
            self.videoOwnerChannelTitle = videoOwnerChannelTitle
        }
    }
}
