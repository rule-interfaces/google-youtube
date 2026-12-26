public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResultSnippet: Hashable, Sendable, JSON.Coded {
        @Named("channelId")
        public var channelId: String?
        @Named("channelTitle")
        public var channelTitle: String?
        public var description: String?
        @Named("liveBroadcastContent")
        public var liveBroadcastContent: Google.YouTube.SearchResultSnippet.LiveBroadcastContent?
        @Named("publishedAt")
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var thumbnails: Google.YouTube.ThumbnailDetails?
        public var title: String?

        public init(
            channelId: String? = nil,
            channelTitle: String? = nil,
            description: String? = nil,
            liveBroadcastContent: Google.YouTube.SearchResultSnippet.LiveBroadcastContent? = nil,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            thumbnails: Google.YouTube.ThumbnailDetails? = nil,
            title: String? = nil
        ) {
            self.channelId = channelId
            self.channelTitle = channelTitle
            self.description = description
            self.liveBroadcastContent = liveBroadcastContent
            self.publishedAt = publishedAt
            self.thumbnails = thumbnails
            self.title = title
        }
    }
}

extension Google.YouTube.SearchResultSnippet.LiveBroadcastContent {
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

extension Google.YouTube.SearchResultSnippet {
    public enum LiveBroadcastContent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case upcoming
        case live
        case completed
        case other(String)
    }
}
