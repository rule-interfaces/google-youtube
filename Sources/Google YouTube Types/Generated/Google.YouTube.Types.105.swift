public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoSnippet: Hashable, Sendable, JSON.Coded {
        @Named("categoryId")
        public var categoryId: String?
        @Named("channelId")
        public var channelId: String?
        @Named("channelTitle")
        public var channelTitle: String?
        @Named("defaultAudioLanguage")
        public var defaultAudioLanguage: String?
        @Named("defaultLanguage")
        public var defaultLanguage: String?
        public var description: String?
        @Named("liveBroadcastContent")
        public var liveBroadcastContent: Google.YouTube.VideoSnippet.LiveBroadcastContent?
        public var localized: Google.YouTube.VideoLocalization?
        @Named("publishedAt")
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tags: [String]?
        public var thumbnails: Google.YouTube.ThumbnailDetails?
        public var title: String?

        public init(
            categoryId: String? = nil,
            channelId: String? = nil,
            channelTitle: String? = nil,
            defaultAudioLanguage: String? = nil,
            defaultLanguage: String? = nil,
            description: String? = nil,
            liveBroadcastContent: Google.YouTube.VideoSnippet.LiveBroadcastContent? = nil,
            localized: Google.YouTube.VideoLocalization? = nil,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tags: [String]? = nil,
            thumbnails: Google.YouTube.ThumbnailDetails? = nil,
            title: String? = nil
        ) {
            self.categoryId = categoryId
            self.channelId = channelId
            self.channelTitle = channelTitle
            self.defaultAudioLanguage = defaultAudioLanguage
            self.defaultLanguage = defaultLanguage
            self.description = description
            self.liveBroadcastContent = liveBroadcastContent
            self.localized = localized
            self.publishedAt = publishedAt
            self.tags = tags
            self.thumbnails = thumbnails
            self.title = title
        }
    }
}

extension Google.YouTube.VideoSnippet.LiveBroadcastContent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "upcoming": .upcoming
            case "live": .live
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .upcoming: "upcoming"
        case .live: "live"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.VideoSnippet {
    public enum LiveBroadcastContent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case upcoming
        case live
        case completed
        case other(String)
    }
}
