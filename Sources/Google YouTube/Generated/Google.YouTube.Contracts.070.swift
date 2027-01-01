public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleYouTubeContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var captions: GoogleYouTubeContracts.API.Captions { get }
            var channelBanners: GoogleYouTubeContracts.API.ChannelBanners { get }
            var playlistImages: GoogleYouTubeContracts.API.PlaylistImages { get }
            var videos: GoogleYouTubeContracts.API.Videos { get }
            var watermarks: GoogleYouTubeContracts.API.Watermarks { get }
            var abuseReports: GoogleYouTubeContracts.API.AbuseReports { get }
            var activities: GoogleYouTubeContracts.API.Activities { get }
            var resumable: GoogleYouTubeContracts.API.Resumable { get }
            var channelSections: GoogleYouTubeContracts.API.ChannelSections { get }
            var channels: GoogleYouTubeContracts.API.Channels { get }
            var commentThreads: GoogleYouTubeContracts.API.CommentThreads { get }
            var comments: GoogleYouTubeContracts.API.Comments { get }
            var i18nLanguages: GoogleYouTubeContracts.API.I18nLanguages { get }
            var i18nRegions: GoogleYouTubeContracts.API.I18nRegions { get }
            var liveBroadcasts: GoogleYouTubeContracts.API.LiveBroadcasts { get }
            var liveChat: GoogleYouTubeContracts.API.LiveChat { get }
            var liveStreams: GoogleYouTubeContracts.API.LiveStreams { get }
            var members: GoogleYouTubeContracts.API.Members { get }
            var membershipsLevels: GoogleYouTubeContracts.API.MembershipsLevels { get }
            var playlistItems: GoogleYouTubeContracts.API.PlaylistItems { get }
            var playlists: GoogleYouTubeContracts.API.Playlists { get }
            var search: GoogleYouTubeContracts.API.Search { get }
            var subscriptions: GoogleYouTubeContracts.API.Subscriptions { get }
            var superChatEvents: GoogleYouTubeContracts.API.SuperChatEvents { get }
            var tests: GoogleYouTubeContracts.API.Tests { get }
            var thirdPartyLinks: GoogleYouTubeContracts.API.ThirdPartyLinks { get }
            var thumbnails: GoogleYouTubeContracts.API.Thumbnails { get }
            var videoAbuseReportReasons: GoogleYouTubeContracts.API.VideoAbuseReportReasons { get }
            var videoCategories: GoogleYouTubeContracts.API.VideoCategories { get }
            var videoTrainability: GoogleYouTubeContracts.API.VideoTrainability { get }
        }
    }
}

extension GoogleYouTubeContracts.API: HTTP.Interface {}
