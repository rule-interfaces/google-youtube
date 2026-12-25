import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResultSnippet: Hashable, Sendable, JSON.Coded {
        public var thumbnails: Google.YouTube.ThumbnailDetails?
        @Named("channelTitle")
        public var channelTitle: String?
        @Named("channelId")
        public var channelId: String?
        public var description: String?
        public var title: String?
        @Named("publishedAt")
        public var publishedAt: String?
        @Named("liveBroadcastContent")
        public var liveBroadcastContent: Google.YouTube.SearchResultSnippet.LiveBroadcastContent?

        public init(
            thumbnails: Google.YouTube.ThumbnailDetails? = nil,
            channelTitle: String? = nil,
            channelId: String? = nil,
            description: String? = nil,
            title: String? = nil,
            publishedAt: String? = nil,
            liveBroadcastContent: Google.YouTube.SearchResultSnippet.LiveBroadcastContent? = nil
        ) {
            self.thumbnails = thumbnails
            self.channelTitle = channelTitle
            self.channelId = channelId
            self.description = description
            self.title = title
            self.publishedAt = publishedAt
            self.liveBroadcastContent = liveBroadcastContent
        }
    }
}

extension Google.YouTube.SearchResultSnippet {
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
