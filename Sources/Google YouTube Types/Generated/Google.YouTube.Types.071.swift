public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistSnippet: Hashable, Sendable, JSON.Coded {
        @Named("channelId")
        public var channelId: String?
        @Named("channelTitle")
        public var channelTitle: String?
        @Named("defaultLanguage")
        public var defaultLanguage: String?
        public var description: String?
        public var localized: Google.YouTube.PlaylistLocalization?
        @Named("publishedAt")
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tags: [String]?
        @Named("thumbnailVideoId")
        public var thumbnailVideoId: String?
        public var thumbnails: Google.YouTube.ThumbnailDetails?
        public var title: String?

        public init(
            channelId: String? = nil,
            channelTitle: String? = nil,
            defaultLanguage: String? = nil,
            description: String? = nil,
            localized: Google.YouTube.PlaylistLocalization? = nil,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tags: [String]? = nil,
            thumbnailVideoId: String? = nil,
            thumbnails: Google.YouTube.ThumbnailDetails? = nil,
            title: String? = nil
        ) {
            self.channelId = channelId
            self.channelTitle = channelTitle
            self.defaultLanguage = defaultLanguage
            self.description = description
            self.localized = localized
            self.publishedAt = publishedAt
            self.tags = tags
            self.thumbnailVideoId = thumbnailVideoId
            self.thumbnails = thumbnails
            self.title = title
        }
    }
}
