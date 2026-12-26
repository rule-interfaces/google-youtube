public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelSnippet: Hashable, Sendable, JSON.Coded {
        public var country: String?
        @Named("customUrl")
        public var customUrl: String?
        @Named("defaultLanguage")
        public var defaultLanguage: String?
        public var description: String?
        public var localized: Google.YouTube.ChannelLocalization?
        @Named("publishedAt")
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var thumbnails: Google.YouTube.ThumbnailDetails?
        public var title: String?

        public init(
            country: String? = nil,
            customUrl: String? = nil,
            defaultLanguage: String? = nil,
            description: String? = nil,
            localized: Google.YouTube.ChannelLocalization? = nil,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            thumbnails: Google.YouTube.ThumbnailDetails? = nil,
            title: String? = nil
        ) {
            self.country = country
            self.customUrl = customUrl
            self.defaultLanguage = defaultLanguage
            self.description = description
            self.localized = localized
            self.publishedAt = publishedAt
            self.thumbnails = thumbnails
            self.title = title
        }
    }
}
