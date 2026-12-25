extension Google.YouTube {
    public struct Path: Sendable {
        let contract: Google.YouTube.API
        public var abuseReports: Google.YouTube.Path.AbuseReports { .init(contract: contract) }
        public var activities: Google.YouTube.Path.Activities { .init(contract: contract) }
        public var captions: Google.YouTube.Path.Captions { .init(contract: contract) }
        public var channelBanners: Google.YouTube.Path.ChannelBanners { .init(contract: contract) }
        public var channelSections: Google.YouTube.Path.ChannelSections { .init(contract: contract) }
        public var channels: Google.YouTube.Path.Channels { .init(contract: contract) }
        public var commentThreads: Google.YouTube.Path.CommentThreads { .init(contract: contract) }
        public var comments: Google.YouTube.Path.Comments { .init(contract: contract) }
        public var i18nLanguages: Google.YouTube.Path.I18nLanguages { .init(contract: contract) }
        public var i18nRegions: Google.YouTube.Path.I18nRegions { .init(contract: contract) }
        public var liveBroadcasts: Google.YouTube.Path.LiveBroadcasts { .init(contract: contract) }
        public var liveChat: Google.YouTube.Path.LiveChat { .init(contract: contract) }
        public var liveStreams: Google.YouTube.Path.LiveStreams { .init(contract: contract) }
        public var members: Google.YouTube.Path.Members { .init(contract: contract) }
        public var membershipsLevels: Google.YouTube.Path.MembershipsLevels { .init(contract: contract) }
        public var playlistImages: Google.YouTube.Path.PlaylistImages { .init(contract: contract) }
        public var playlistItems: Google.YouTube.Path.PlaylistItems { .init(contract: contract) }
        public var playlists: Google.YouTube.Path.Playlists { .init(contract: contract) }
        public var search: Google.YouTube.Path.Search { .init(contract: contract) }
        public var subscriptions: Google.YouTube.Path.Subscriptions { .init(contract: contract) }
        public var superChatEvents: Google.YouTube.Path.SuperChatEvents { .init(contract: contract) }
        public var tests: Google.YouTube.Path.Tests { .init(contract: contract) }
        public var thirdPartyLinks: Google.YouTube.Path.ThirdPartyLinks { .init(contract: contract) }
        public var thumbnails: Google.YouTube.Path.Thumbnails { .init(contract: contract) }
        public var videoAbuseReportReasons: Google.YouTube.Path.VideoAbuseReportReasons { .init(contract: contract) }
        public var videoCategories: Google.YouTube.Path.VideoCategories { .init(contract: contract) }
        public var videoTrainability: Google.YouTube.Path.VideoTrainability { .init(contract: contract) }
        public var videosBatchGetStats: Google.YouTube.Path.VideosBatchGetStats { .init(contract: contract) }
        public var videos: Google.YouTube.Path.Videos { .init(contract: contract) }
        public var watermarks: Google.YouTube.Path.Watermarks { .init(contract: contract) }

        public init(_ api: Google.YouTube.API) { contract = api }
    }
}
