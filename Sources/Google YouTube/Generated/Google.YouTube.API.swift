public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Google.YouTube {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var playlistItems: Google.YouTube.API.PlaylistItems { get }
            var comments: Google.YouTube.API.Comments { get }
            var i18nRegions: Google.YouTube.API.I18nRegions { get }
            var videos: Google.YouTube.API.Videos { get }
            var videosBatchGetStats: Google.YouTube.API.VideosBatchGetStats { get }
            var tests: Google.YouTube.API.Tests { get }
            var activities: Google.YouTube.API.Activities { get }
            var i18nLanguages: Google.YouTube.API.I18nLanguages { get }
            var channelBanners: Google.YouTube.API.ChannelBanners { get }
            var videoCategories: Google.YouTube.API.VideoCategories { get }
            var videoAbuseReportReasons: Google.YouTube.API.VideoAbuseReportReasons { get }
            var abuseReports: Google.YouTube.API.AbuseReports { get }
            var membershipsLevels: Google.YouTube.API.MembershipsLevels { get }
            var thirdPartyLinks: Google.YouTube.API.ThirdPartyLinks { get }
            var channelSections: Google.YouTube.API.ChannelSections { get }
            var liveChat: Google.YouTube.API.LiveChat { get }
            var playlistImages: Google.YouTube.API.PlaylistImages { get }
            var commentThreads: Google.YouTube.API.CommentThreads { get }
            var thumbnails: Google.YouTube.API.Thumbnails { get }
            var members: Google.YouTube.API.Members { get }
            var superChatEvents: Google.YouTube.API.SuperChatEvents { get }
            var captions: Google.YouTube.API.Captions { get }
            var search: Google.YouTube.API.Search { get }
            var liveBroadcasts: Google.YouTube.API.LiveBroadcasts { get }
            var subscriptions: Google.YouTube.API.Subscriptions { get }
            var channels: Google.YouTube.API.Channels { get }
            var playlists: Google.YouTube.API.Playlists { get }
            var watermarks: Google.YouTube.API.Watermarks { get }
            var liveStreams: Google.YouTube.API.LiveStreams { get }
            var videoTrainability: Google.YouTube.API.VideoTrainability { get }
        }
    }
}

extension Google.YouTube.API: HTTP.Interface {}
