import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelSectionSnippet: Hashable, Sendable, JSON.Coded {
        @Named("channelId")
        public var channelId: String?
        @Named("defaultLanguage")
        public var defaultLanguage: String?
        public var localized: Google.YouTube.ChannelSectionLocalization?
        public var position: UInt32?
        public var style: Google.YouTube.ChannelSectionSnippet.Style?
        public var title: String?
        public var type: Google.YouTube.ChannelSectionSnippet.TypeValue?

        public init(
            channelId: String? = nil,
            defaultLanguage: String? = nil,
            localized: Google.YouTube.ChannelSectionLocalization? = nil,
            position: UInt32? = nil,
            style: Google.YouTube.ChannelSectionSnippet.Style? = nil,
            title: String? = nil,
            type: Google.YouTube.ChannelSectionSnippet.TypeValue? = nil
        ) {
            self.channelId = channelId
            self.defaultLanguage = defaultLanguage
            self.localized = localized
            self.position = position
            self.style = style
            self.title = title
            self.type = type
        }
    }
}

extension Google.YouTube.ChannelSectionSnippet.Style {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "channelsectionStyleUnspecified": .channelsectionStyleUnspecified
            case "horizontalRow": .horizontalRow
            case "verticalList": .verticalList
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .channelsectionStyleUnspecified: "channelsectionStyleUnspecified"
        case .horizontalRow: "horizontalRow"
        case .verticalList: "verticalList"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ChannelSectionSnippet.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "channelsectionTypeUndefined": .channelsectionTypeUndefined
            case "singlePlaylist": .singlePlaylist
            case "multiplePlaylists": .multiplePlaylists
            case "popularUploads": .popularUploads
            case "recentUploads": .recentUploads
            case "likes": .likes
            case "allPlaylists": .allPlaylists
            case "likedPlaylists": .likedPlaylists
            case "recentPosts": .recentPosts
            case "recentActivity": .recentActivity
            case "liveEvents": .liveEvents
            case "upcomingEvents": .upcomingEvents
            case "completedEvents": .completedEvents
            case "multipleChannels": .multipleChannels
            case "postedVideos": .postedVideos
            case "postedPlaylists": .postedPlaylists
            case "subscriptions": .subscriptions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .channelsectionTypeUndefined: "channelsectionTypeUndefined"
        case .singlePlaylist: "singlePlaylist"
        case .multiplePlaylists: "multiplePlaylists"
        case .popularUploads: "popularUploads"
        case .recentUploads: "recentUploads"
        case .likes: "likes"
        case .allPlaylists: "allPlaylists"
        case .likedPlaylists: "likedPlaylists"
        case .recentPosts: "recentPosts"
        case .recentActivity: "recentActivity"
        case .liveEvents: "liveEvents"
        case .upcomingEvents: "upcomingEvents"
        case .completedEvents: "completedEvents"
        case .multipleChannels: "multipleChannels"
        case .postedVideos: "postedVideos"
        case .postedPlaylists: "postedPlaylists"
        case .subscriptions: "subscriptions"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ChannelSectionSnippet {
    public enum Style: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case channelsectionStyleUnspecified
        case horizontalRow
        case verticalList
        case other(String)
    }
}

extension Google.YouTube.ChannelSectionSnippet {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case channelsectionTypeUndefined
        case singlePlaylist
        case multiplePlaylists
        case popularUploads
        case recentUploads
        case likes
        case allPlaylists
        case likedPlaylists
        case recentPosts
        case recentActivity
        case liveEvents
        case upcomingEvents
        case completedEvents
        case multipleChannels
        case postedVideos
        case postedPlaylists
        case subscriptions
        case other(String)
    }
}
