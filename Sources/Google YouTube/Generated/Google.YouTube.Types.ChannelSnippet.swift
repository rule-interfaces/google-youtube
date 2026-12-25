import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelSnippet: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var thumbnails: Google.YouTube.ThumbnailDetails?
        @Named("publishedAt")
        public var publishedAt: String?
        public var localized: Google.YouTube.ChannelLocalization?
        @Named("defaultLanguage")
        public var defaultLanguage: String?
        @Named("customUrl")
        public var customUrl: String?
        public var description: String?
        public var title: String?

        public init(
            country: String? = nil,
            thumbnails: Google.YouTube.ThumbnailDetails? = nil,
            publishedAt: String? = nil,
            localized: Google.YouTube.ChannelLocalization? = nil,
            defaultLanguage: String? = nil,
            customUrl: String? = nil,
            description: String? = nil,
            title: String? = nil
        ) {
            self.country = country
            self.thumbnails = thumbnails
            self.publishedAt = publishedAt
            self.localized = localized
            self.defaultLanguage = defaultLanguage
            self.customUrl = customUrl
            self.description = description
            self.title = title
        }
    }
}
