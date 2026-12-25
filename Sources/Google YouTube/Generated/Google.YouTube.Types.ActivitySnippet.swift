import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivitySnippet: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("channelTitle")
        public var channelTitle: String?
        @Named("groupId")
        public var groupId: String?
        @Named("publishedAt")
        public var publishedAt: String?
        @Named("channelId")
        public var channelId: String?
        public var title: String?
        public var thumbnails: Google.YouTube.ThumbnailDetails?
        public var type: Google.YouTube.ActivitySnippet.TypeValue?

        public init(
            description: String? = nil,
            channelTitle: String? = nil,
            groupId: String? = nil,
            publishedAt: String? = nil,
            channelId: String? = nil,
            title: String? = nil,
            thumbnails: Google.YouTube.ThumbnailDetails? = nil,
            type: Google.YouTube.ActivitySnippet.TypeValue? = nil
        ) {
            self.description = description
            self.channelTitle = channelTitle
            self.groupId = groupId
            self.publishedAt = publishedAt
            self.channelId = channelId
            self.title = title
            self.thumbnails = thumbnails
            self.type = type
        }
    }
}

extension Google.YouTube.ActivitySnippet {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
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
        public var rawValue: String {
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
}
