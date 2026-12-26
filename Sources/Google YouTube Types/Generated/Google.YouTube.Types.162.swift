public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivitySnippet: Hashable, Sendable, JSON.Coded {
        @Named("channelId")
        public var channelId: String?
        @Named("channelTitle")
        public var channelTitle: String?
        public var description: String?
        @Named("groupId")
        public var groupId: String?
        @Named("publishedAt")
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var thumbnails: Google.YouTube.ThumbnailDetails?
        public var title: String?
        public var type: Google.YouTube.ActivitySnippet.TypeValue?

        public init(
            channelId: String? = nil,
            channelTitle: String? = nil,
            description: String? = nil,
            groupId: String? = nil,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            thumbnails: Google.YouTube.ThumbnailDetails? = nil,
            title: String? = nil,
            type: Google.YouTube.ActivitySnippet.TypeValue? = nil
        ) {
            self.channelId = channelId
            self.channelTitle = channelTitle
            self.description = description
            self.groupId = groupId
            self.publishedAt = publishedAt
            self.thumbnails = thumbnails
            self.title = title
            self.type = type
        }
    }
}

extension Google.YouTube.ActivitySnippet.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "typeUnspecified": .typeUnspecified
            case "upload": .upload
            case "comment": .comment
            case "subscription": .subscription
            case "playlistItem": .playlistItem
            case "recommendation": .recommendation
            case "bulletin": .bulletin
            case "social": .social
            case "channelItem": .channelItem
            case "promotedItem": .promotedItem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "typeUnspecified"
        case .upload: "upload"
        case .comment: "comment"
        case .subscription: "subscription"
        case .playlistItem: "playlistItem"
        case .recommendation: "recommendation"
        case .bulletin: "bulletin"
        case .social: "social"
        case .channelItem: "channelItem"
        case .promotedItem: "promotedItem"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ActivitySnippet {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case upload
        case comment
        case subscription
        case playlistItem
        case recommendation
        case bulletin
        case social
        case channelItem
        case promotedItem
        case other(String)
    }
}
