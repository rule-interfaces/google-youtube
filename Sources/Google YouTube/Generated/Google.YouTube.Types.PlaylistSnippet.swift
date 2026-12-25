import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistSnippet: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("channelTitle")
        public var channelTitle: String?
        @Named("defaultLanguage")
        public var defaultLanguage: String?
        public var tags: [String]?
        @Named("channelId")
        public var channelId: String?
        public var thumbnails: Google.YouTube.ThumbnailDetails?
        public var localized: Google.YouTube.PlaylistLocalization?
        @Named("thumbnailVideoId")
        public var thumbnailVideoId: String?
        @Named("publishedAt")
        public var publishedAt: String?
        public var title: String?

        public init(
            description: String? = nil,
            channelTitle: String? = nil,
            defaultLanguage: String? = nil,
            tags: [String]? = nil,
            channelId: String? = nil,
            thumbnails: Google.YouTube.ThumbnailDetails? = nil,
            localized: Google.YouTube.PlaylistLocalization? = nil,
            thumbnailVideoId: String? = nil,
            publishedAt: String? = nil,
            title: String? = nil
        ) {
            self.description = description
            self.channelTitle = channelTitle
            self.defaultLanguage = defaultLanguage
            self.tags = tags
            self.channelId = channelId
            self.thumbnails = thumbnails
            self.localized = localized
            self.thumbnailVideoId = thumbnailVideoId
            self.publishedAt = publishedAt
            self.title = title
        }
    }
}
