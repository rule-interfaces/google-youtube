import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoSnippet: Hashable, Sendable, JSON.Coded {
        @Named("defaultLanguage")
        public var defaultLanguage: String?
        @Named("publishedAt")
        public var publishedAt: String?
        @Named("liveBroadcastContent")
        public var liveBroadcastContent: Google.YouTube.VideoSnippet.LiveBroadcastContent?
        @Named("channelTitle")
        public var channelTitle: String?
        public var localized: Google.YouTube.VideoLocalization?
        @Named("channelId")
        public var channelId: String?
        public var title: String?
        @Named("defaultAudioLanguage")
        public var defaultAudioLanguage: String?
        public var tags: [String]?
        @Named("categoryId")
        public var categoryId: String?
        public var description: String?
        public var thumbnails: Google.YouTube.ThumbnailDetails?

        public init(
            defaultLanguage: String? = nil,
            publishedAt: String? = nil,
            liveBroadcastContent: Google.YouTube.VideoSnippet.LiveBroadcastContent? = nil,
            channelTitle: String? = nil,
            localized: Google.YouTube.VideoLocalization? = nil,
            channelId: String? = nil,
            title: String? = nil,
            defaultAudioLanguage: String? = nil,
            tags: [String]? = nil,
            categoryId: String? = nil,
            description: String? = nil,
            thumbnails: Google.YouTube.ThumbnailDetails? = nil
        ) {
            self.defaultLanguage = defaultLanguage
            self.publishedAt = publishedAt
            self.liveBroadcastContent = liveBroadcastContent
            self.channelTitle = channelTitle
            self.localized = localized
            self.channelId = channelId
            self.title = title
            self.defaultAudioLanguage = defaultAudioLanguage
            self.tags = tags
            self.categoryId = categoryId
            self.description = description
            self.thumbnails = thumbnails
        }
    }
}

extension Google.YouTube.VideoSnippet {
    public enum LiveBroadcastContent: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case upcoming
        case live
        case completed
        case other(String)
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
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .upcoming: "upcoming"
            case .live: "live"
            case .completed: "completed"
            case .other(let value): value
            }
        }
    }
}
