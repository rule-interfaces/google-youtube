# google-youtube

Upload a video to YouTube over an HTTP client: consent, an access token, a resumable upload in parts, and making the video public.

Class: composition.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-youtube", branch: "main")`
- `.product(name: "Google YouTube", package: "google-youtube")`
- `.product(name: "Google YouTube HTTP Client", package: "google-youtube")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google YouTube Test Support", package: "google-youtube")`

## Products

- `Google YouTube` (library)
- `Google YouTube HTTP Client` (library)
- `Google YouTube Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Google_YouTube

- `Google.YouTube.API` (typealias)
- `Google.YouTube.Comment.Channel` (enum)
- `Google.YouTube.Error` (struct)
- `Google.YouTube.Failure` (enum)
- `Google.YouTube.Failure.Refusal` (struct)
- `Google.YouTube.Failure.Refusal.Body` (typealias)
- `Google.YouTube.Failure.Refusal.Buffer` (typealias)
- `Google.YouTube.Failure.Refusal.Failure` (typealias)
- `Google.YouTube.Failure.Refusal.Input` (typealias)
- `Google.YouTube.Failure.Refusal.Output` (typealias)
- `Google.YouTube.Path` (struct)
- `Google.YouTube.Path.AbuseReports` (struct)
- `Google.YouTube.Path.Activities` (struct)
- `Google.YouTube.Path.Captions` (struct)
- `Google.YouTube.Path.Captions.Item` (struct)
- `Google.YouTube.Path.Captions.Upload` (struct)
- `Google.YouTube.Path.ChannelBanners` (struct)
- `Google.YouTube.Path.ChannelBanners.Insert` (struct)
- `Google.YouTube.Path.ChannelBanners.Insert.Upload` (struct)
- `Google.YouTube.Path.ChannelSections` (struct)
- `Google.YouTube.Path.Channels` (struct)
- `Google.YouTube.Path.CommentThreads` (struct)
- `Google.YouTube.Path.Comments` (struct)
- `Google.YouTube.Path.Comments.MarkAsSpam` (struct)
- `Google.YouTube.Path.Comments.SetModerationStatus` (struct)
- `Google.YouTube.Path.I18nLanguages` (struct)
- `Google.YouTube.Path.I18nRegions` (struct)
- `Google.YouTube.Path.LiveBroadcasts` (struct)
- `Google.YouTube.Path.LiveBroadcasts.Bind` (struct)
- `Google.YouTube.Path.LiveBroadcasts.Cuepoint` (struct)
- `Google.YouTube.Path.LiveBroadcasts.Transition` (struct)
- `Google.YouTube.Path.LiveChat` (struct)
- `Google.YouTube.Path.LiveChat.Bans` (struct)
- `Google.YouTube.Path.LiveChat.Messages` (struct)
- `Google.YouTube.Path.LiveChat.Messages.Stream` (struct)
- `Google.YouTube.Path.LiveChat.Messages.Transition` (struct)
- `Google.YouTube.Path.LiveChat.Moderators` (struct)
- `Google.YouTube.Path.LiveStreams` (struct)
- `Google.YouTube.Path.Members` (struct)
- `Google.YouTube.Path.MembershipsLevels` (struct)
- `Google.YouTube.Path.PlaylistImages` (struct)
- `Google.YouTube.Path.PlaylistImages.Upload` (struct)
- `Google.YouTube.Path.PlaylistItems` (struct)
- `Google.YouTube.Path.Playlists` (struct)
- `Google.YouTube.Path.Search` (struct)
- `Google.YouTube.Path.Subscriptions` (struct)
- `Google.YouTube.Path.SuperChatEvents` (struct)
- `Google.YouTube.Path.Tests` (struct)
- `Google.YouTube.Path.ThirdPartyLinks` (struct)
- `Google.YouTube.Path.Thumbnails` (struct)
- `Google.YouTube.Path.Thumbnails.Set` (struct)
- `Google.YouTube.Path.Thumbnails.Set.Upload` (struct)
- `Google.YouTube.Path.VideoAbuseReportReasons` (struct)
- `Google.YouTube.Path.VideoCategories` (struct)
- `Google.YouTube.Path.VideoTrainability` (struct)
- `Google.YouTube.Path.Videos` (struct)
- `Google.YouTube.Path.Videos.GetRating` (struct)
- `Google.YouTube.Path.Videos.Rate` (struct)
- `Google.YouTube.Path.Videos.ReportAbuse` (struct)
- `Google.YouTube.Path.Videos.Upload` (struct)
- `Google.YouTube.Path.Watermarks` (struct)
- `Google.YouTube.Path.Watermarks.Set` (struct)
- `Google.YouTube.Path.Watermarks.Set.Upload` (struct)
- `Google.YouTube.Path.Watermarks.Unset` (struct)
- `Google.YouTube.Upload` (struct)
- `Google.YouTube.Upload.Bytes` (struct)
- `Google.YouTube.Upload.Bytes.Buffer` (typealias)
- `Google.YouTube.Upload.Bytes.Failure` (typealias)
- `Google.YouTube.Upload.Bytes.Input` (typealias)
- `Google.YouTube.Upload.Bytes.Output` (typealias)
- `Google.YouTube.Upload.Progress` (enum)
- `Google.YouTube.Upload.Progress.Reply` (struct)
- `Google.YouTube.Upload.Progress.Reply.Body` (typealias)
- `Google.YouTube.Upload.Progress.Reply.Buffer` (typealias)
- `Google.YouTube.Upload.Progress.Reply.Failure` (typealias)
- `Google.YouTube.Upload.Progress.Reply.Input` (typealias)
- `Google.YouTube.Upload.Progress.Reply.Output` (typealias)
- `Google.YouTube.Upload.Range` (enum)
- `Google.YouTube.Upload.Reply` (struct)
- `Google.YouTube.Upload.Reply.Body` (typealias)
- `Google.YouTube.Upload.Reply.Buffer` (typealias)
- `Google.YouTube.Upload.Reply.Failure` (typealias)
- `Google.YouTube.Upload.Reply.Input` (typealias)
- `Google.YouTube.Upload.Reply.Output` (typealias)
- `Google.YouTube.Uploads` (struct)
- `Google.YouTube.Uploads.Interface` (protocol)
- `GoogleYouTubeContracts` (enum)
- `GoogleYouTubeContracts.API` (struct)
- `GoogleYouTubeContracts.API.AbuseReports` (struct)
- `GoogleYouTubeContracts.API.AbuseReports.Interface` (protocol)
- `GoogleYouTubeContracts.API.AbuseReports.Request` (enum)
- `GoogleYouTubeContracts.API.AbuseReports.Request.Create` (struct)
- `GoogleYouTubeContracts.API.AbuseReports.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.Activities` (struct)
- `GoogleYouTubeContracts.API.Activities.Interface` (protocol)
- `GoogleYouTubeContracts.API.Activities.Request` (enum)
- `GoogleYouTubeContracts.API.Activities.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.Captions` (struct)
- `GoogleYouTubeContracts.API.Captions.Interface` (protocol)
- `GoogleYouTubeContracts.API.Captions.Request` (enum)
- `GoogleYouTubeContracts.API.Captions.Request.Create` (struct)
- `GoogleYouTubeContracts.API.Captions.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.Captions.Request.DeleteQuery` (struct)
- `GoogleYouTubeContracts.API.Captions.Request.GetQuery` (struct)
- `GoogleYouTubeContracts.API.Captions.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.Captions.Request.Replace` (struct)
- `GoogleYouTubeContracts.API.Captions.Request.ReplaceQuery` (struct)
- `GoogleYouTubeContracts.API.Captions.Upload` (struct)
- `GoogleYouTubeContracts.API.Captions.Upload.Interface` (protocol)
- `GoogleYouTubeContracts.API.Captions.Upload.Request` (enum)
- `GoogleYouTubeContracts.API.Captions.Upload.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.Captions.Upload.Request.ReplaceQuery` (struct)
- `GoogleYouTubeContracts.API.ChannelBanners` (struct)
- `GoogleYouTubeContracts.API.ChannelBanners.Insert` (struct)
- `GoogleYouTubeContracts.API.ChannelBanners.Insert.Interface` (protocol)
- `GoogleYouTubeContracts.API.ChannelBanners.Insert.Request` (enum)
- `GoogleYouTubeContracts.API.ChannelBanners.Insert.Request.Create` (struct)
- `GoogleYouTubeContracts.API.ChannelBanners.Insert.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.ChannelBanners.Insert.Upload` (struct)
- `GoogleYouTubeContracts.API.ChannelBanners.Insert.Upload.Interface` (protocol)
- `GoogleYouTubeContracts.API.ChannelBanners.Insert.Upload.Request` (enum)
- `GoogleYouTubeContracts.API.ChannelBanners.Insert.Upload.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.ChannelBanners.Interface` (protocol)
- `GoogleYouTubeContracts.API.ChannelSections` (struct)
- `GoogleYouTubeContracts.API.ChannelSections.Interface` (protocol)
- `GoogleYouTubeContracts.API.ChannelSections.Request` (enum)
- `GoogleYouTubeContracts.API.ChannelSections.Request.Create` (struct)
- `GoogleYouTubeContracts.API.ChannelSections.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.ChannelSections.Request.DeleteQuery` (struct)
- `GoogleYouTubeContracts.API.ChannelSections.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.ChannelSections.Request.Replace` (struct)
- `GoogleYouTubeContracts.API.ChannelSections.Request.ReplaceQuery` (struct)
- `GoogleYouTubeContracts.API.Channels` (struct)
- `GoogleYouTubeContracts.API.Channels.Interface` (protocol)
- `GoogleYouTubeContracts.API.Channels.Request` (enum)
- `GoogleYouTubeContracts.API.Channels.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.Channels.Request.Replace` (struct)
- `GoogleYouTubeContracts.API.Channels.Request.ReplaceQuery` (struct)
- `GoogleYouTubeContracts.API.CommentThreads` (struct)
- `GoogleYouTubeContracts.API.CommentThreads.Interface` (protocol)
- `GoogleYouTubeContracts.API.CommentThreads.Request` (enum)
- `GoogleYouTubeContracts.API.CommentThreads.Request.Create` (struct)
- `GoogleYouTubeContracts.API.CommentThreads.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery.ModerationStatus` (enum)
- `GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery.Order` (enum)
- `GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery.TextFormat` (enum)
- `GoogleYouTubeContracts.API.Comments` (struct)
- `GoogleYouTubeContracts.API.Comments.Interface` (protocol)
- `GoogleYouTubeContracts.API.Comments.MarkAsSpam` (struct)
- `GoogleYouTubeContracts.API.Comments.MarkAsSpam.Interface` (protocol)
- `GoogleYouTubeContracts.API.Comments.MarkAsSpam.Request` (enum)
- `GoogleYouTubeContracts.API.Comments.MarkAsSpam.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.Comments.Request` (enum)
- `GoogleYouTubeContracts.API.Comments.Request.Create` (struct)
- `GoogleYouTubeContracts.API.Comments.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.Comments.Request.DeleteQuery` (struct)
- `GoogleYouTubeContracts.API.Comments.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.Comments.Request.ListQuery.TextFormat` (enum)
- `GoogleYouTubeContracts.API.Comments.Request.Replace` (struct)
- `GoogleYouTubeContracts.API.Comments.Request.ReplaceQuery` (struct)
- `GoogleYouTubeContracts.API.Comments.SetModerationStatus` (struct)
- `GoogleYouTubeContracts.API.Comments.SetModerationStatus.Interface` (protocol)
- `GoogleYouTubeContracts.API.Comments.SetModerationStatus.Request` (enum)
- `GoogleYouTubeContracts.API.Comments.SetModerationStatus.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.Comments.SetModerationStatus.Request.CreateQuery.ModerationStatus` (enum)
- `GoogleYouTubeContracts.API.I18nLanguages` (struct)
- `GoogleYouTubeContracts.API.I18nLanguages.Interface` (protocol)
- `GoogleYouTubeContracts.API.I18nLanguages.Request` (enum)
- `GoogleYouTubeContracts.API.I18nLanguages.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.I18nRegions` (struct)
- `GoogleYouTubeContracts.API.I18nRegions.Interface` (protocol)
- `GoogleYouTubeContracts.API.I18nRegions.Request` (enum)
- `GoogleYouTubeContracts.API.I18nRegions.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.Interface` (protocol)
- `GoogleYouTubeContracts.API.LiveBroadcasts` (struct)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Bind` (struct)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Bind.Interface` (protocol)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Bind.Request` (enum)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Bind.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint` (struct)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Interface` (protocol)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Request` (enum)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Request.Create` (struct)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Request.Create.CueType` (enum)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Interface` (protocol)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Request` (enum)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Request.Create` (struct)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Request.DeleteQuery` (struct)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Request.ListQuery.BroadcastStatus` (enum)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Request.ListQuery.BroadcastType` (enum)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Request.Replace` (struct)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Request.ReplaceQuery` (struct)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Transition` (struct)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Transition.Interface` (protocol)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Transition.Request` (enum)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Transition.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.LiveBroadcasts.Transition.Request.CreateQuery.BroadcastStatus` (enum)
- `GoogleYouTubeContracts.API.LiveChat` (struct)
- `GoogleYouTubeContracts.API.LiveChat.Bans` (struct)
- `GoogleYouTubeContracts.API.LiveChat.Bans.Interface` (protocol)
- `GoogleYouTubeContracts.API.LiveChat.Bans.Request` (enum)
- `GoogleYouTubeContracts.API.LiveChat.Bans.Request.Create` (struct)
- `GoogleYouTubeContracts.API.LiveChat.Bans.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.LiveChat.Bans.Request.DeleteQuery` (struct)
- `GoogleYouTubeContracts.API.LiveChat.Interface` (protocol)
- `GoogleYouTubeContracts.API.LiveChat.Messages` (struct)
- `GoogleYouTubeContracts.API.LiveChat.Messages.Interface` (protocol)
- `GoogleYouTubeContracts.API.LiveChat.Messages.Request` (enum)
- `GoogleYouTubeContracts.API.LiveChat.Messages.Request.Create` (struct)
- `GoogleYouTubeContracts.API.LiveChat.Messages.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.LiveChat.Messages.Request.DeleteQuery` (struct)
- `GoogleYouTubeContracts.API.LiveChat.Messages.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.LiveChat.Messages.Stream` (struct)
- `GoogleYouTubeContracts.API.LiveChat.Messages.Stream.Interface` (protocol)
- `GoogleYouTubeContracts.API.LiveChat.Messages.Stream.Request` (enum)
- `GoogleYouTubeContracts.API.LiveChat.Messages.Stream.Request.GetQuery` (struct)
- `GoogleYouTubeContracts.API.LiveChat.Messages.Transition` (struct)
- `GoogleYouTubeContracts.API.LiveChat.Messages.Transition.Interface` (protocol)
- `GoogleYouTubeContracts.API.LiveChat.Messages.Transition.Request` (enum)
- `GoogleYouTubeContracts.API.LiveChat.Messages.Transition.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.LiveChat.Messages.Transition.Request.CreateQuery.Status` (enum)
- `GoogleYouTubeContracts.API.LiveChat.Moderators` (struct)
- `GoogleYouTubeContracts.API.LiveChat.Moderators.Interface` (protocol)
- `GoogleYouTubeContracts.API.LiveChat.Moderators.Request` (enum)
- `GoogleYouTubeContracts.API.LiveChat.Moderators.Request.Create` (struct)
- `GoogleYouTubeContracts.API.LiveChat.Moderators.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.LiveChat.Moderators.Request.DeleteQuery` (struct)
- `GoogleYouTubeContracts.API.LiveChat.Moderators.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.LiveStreams` (struct)
- `GoogleYouTubeContracts.API.LiveStreams.Interface` (protocol)
- `GoogleYouTubeContracts.API.LiveStreams.Request` (enum)
- `GoogleYouTubeContracts.API.LiveStreams.Request.Create` (struct)
- `GoogleYouTubeContracts.API.LiveStreams.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.LiveStreams.Request.DeleteQuery` (struct)
- `GoogleYouTubeContracts.API.LiveStreams.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.LiveStreams.Request.Replace` (struct)
- `GoogleYouTubeContracts.API.LiveStreams.Request.ReplaceQuery` (struct)
- `GoogleYouTubeContracts.API.Members` (struct)
- `GoogleYouTubeContracts.API.Members.Interface` (protocol)
- `GoogleYouTubeContracts.API.Members.Request` (enum)
- `GoogleYouTubeContracts.API.Members.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.Members.Request.ListQuery.Mode` (enum)
- `GoogleYouTubeContracts.API.MembershipsLevels` (struct)
- `GoogleYouTubeContracts.API.MembershipsLevels.Interface` (protocol)
- `GoogleYouTubeContracts.API.MembershipsLevels.Request` (enum)
- `GoogleYouTubeContracts.API.MembershipsLevels.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.PlaylistImages` (struct)
- `GoogleYouTubeContracts.API.PlaylistImages.Interface` (protocol)
- `GoogleYouTubeContracts.API.PlaylistImages.Request` (enum)
- `GoogleYouTubeContracts.API.PlaylistImages.Request.Create` (struct)
- `GoogleYouTubeContracts.API.PlaylistImages.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.PlaylistImages.Request.DeleteQuery` (struct)
- `GoogleYouTubeContracts.API.PlaylistImages.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.PlaylistImages.Request.Replace` (struct)
- `GoogleYouTubeContracts.API.PlaylistImages.Request.ReplaceQuery` (struct)
- `GoogleYouTubeContracts.API.PlaylistImages.Upload` (struct)
- `GoogleYouTubeContracts.API.PlaylistImages.Upload.Interface` (protocol)
- `GoogleYouTubeContracts.API.PlaylistImages.Upload.Request` (enum)
- `GoogleYouTubeContracts.API.PlaylistImages.Upload.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.PlaylistImages.Upload.Request.ReplaceQuery` (struct)
- `GoogleYouTubeContracts.API.PlaylistItems` (struct)
- `GoogleYouTubeContracts.API.PlaylistItems.Interface` (protocol)
- `GoogleYouTubeContracts.API.PlaylistItems.Request` (enum)
- `GoogleYouTubeContracts.API.PlaylistItems.Request.Create` (struct)
- `GoogleYouTubeContracts.API.PlaylistItems.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.PlaylistItems.Request.DeleteQuery` (struct)
- `GoogleYouTubeContracts.API.PlaylistItems.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.PlaylistItems.Request.Replace` (struct)
- `GoogleYouTubeContracts.API.PlaylistItems.Request.ReplaceQuery` (struct)
- `GoogleYouTubeContracts.API.Playlists` (struct)
- `GoogleYouTubeContracts.API.Playlists.Interface` (protocol)
- `GoogleYouTubeContracts.API.Playlists.Request` (enum)
- `GoogleYouTubeContracts.API.Playlists.Request.Create` (struct)
- `GoogleYouTubeContracts.API.Playlists.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.Playlists.Request.DeleteQuery` (struct)
- `GoogleYouTubeContracts.API.Playlists.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.Playlists.Request.Replace` (struct)
- `GoogleYouTubeContracts.API.Playlists.Request.ReplaceQuery` (struct)
- `GoogleYouTubeContracts.API.Search` (struct)
- `GoogleYouTubeContracts.API.Search.Interface` (protocol)
- `GoogleYouTubeContracts.API.Search.Request` (enum)
- `GoogleYouTubeContracts.API.Search.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.Search.Request.ListQuery.ChannelType` (enum)
- `GoogleYouTubeContracts.API.Search.Request.ListQuery.EventType` (enum)
- `GoogleYouTubeContracts.API.Search.Request.ListQuery.Order` (enum)
- `GoogleYouTubeContracts.API.Search.Request.ListQuery.SafeSearch` (enum)
- `GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoCaption` (enum)
- `GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoDefinition` (enum)
- `GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoDimension` (enum)
- `GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoDuration` (enum)
- `GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoEmbeddable` (enum)
- `GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoLicense` (enum)
- `GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoPaidProductPlacement` (enum)
- `GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoSyndicated` (enum)
- `GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoType` (enum)
- `GoogleYouTubeContracts.API.Subscriptions` (struct)
- `GoogleYouTubeContracts.API.Subscriptions.Interface` (protocol)
- `GoogleYouTubeContracts.API.Subscriptions.Request` (enum)
- `GoogleYouTubeContracts.API.Subscriptions.Request.Create` (struct)
- `GoogleYouTubeContracts.API.Subscriptions.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.Subscriptions.Request.DeleteQuery` (struct)
- `GoogleYouTubeContracts.API.Subscriptions.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.Subscriptions.Request.ListQuery.Order` (enum)
- `GoogleYouTubeContracts.API.SuperChatEvents` (struct)
- `GoogleYouTubeContracts.API.SuperChatEvents.Interface` (protocol)
- `GoogleYouTubeContracts.API.SuperChatEvents.Request` (enum)
- `GoogleYouTubeContracts.API.SuperChatEvents.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.Tests` (struct)
- `GoogleYouTubeContracts.API.Tests.Interface` (protocol)
- `GoogleYouTubeContracts.API.Tests.Request` (enum)
- `GoogleYouTubeContracts.API.Tests.Request.Create` (struct)
- `GoogleYouTubeContracts.API.Tests.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.ThirdPartyLinks` (struct)
- `GoogleYouTubeContracts.API.ThirdPartyLinks.Interface` (protocol)
- `GoogleYouTubeContracts.API.ThirdPartyLinks.Request` (enum)
- `GoogleYouTubeContracts.API.ThirdPartyLinks.Request.Create` (struct)
- `GoogleYouTubeContracts.API.ThirdPartyLinks.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.ThirdPartyLinks.Request.DeleteQuery` (struct)
- `GoogleYouTubeContracts.API.ThirdPartyLinks.Request.DeleteQuery.TypeValue` (enum)
- `GoogleYouTubeContracts.API.ThirdPartyLinks.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.ThirdPartyLinks.Request.ListQuery.TypeValue` (enum)
- `GoogleYouTubeContracts.API.ThirdPartyLinks.Request.Replace` (struct)
- `GoogleYouTubeContracts.API.ThirdPartyLinks.Request.ReplaceQuery` (struct)
- `GoogleYouTubeContracts.API.Thumbnails` (struct)
- `GoogleYouTubeContracts.API.Thumbnails.Interface` (protocol)
- `GoogleYouTubeContracts.API.Thumbnails.Set` (struct)
- `GoogleYouTubeContracts.API.Thumbnails.Set.Interface` (protocol)
- `GoogleYouTubeContracts.API.Thumbnails.Set.Request` (enum)
- `GoogleYouTubeContracts.API.Thumbnails.Set.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.Thumbnails.Set.Upload` (struct)
- `GoogleYouTubeContracts.API.Thumbnails.Set.Upload.Interface` (protocol)
- `GoogleYouTubeContracts.API.Thumbnails.Set.Upload.Request` (enum)
- `GoogleYouTubeContracts.API.Thumbnails.Set.Upload.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.VideoAbuseReportReasons` (struct)
- `GoogleYouTubeContracts.API.VideoAbuseReportReasons.Interface` (protocol)
- `GoogleYouTubeContracts.API.VideoAbuseReportReasons.Request` (enum)
- `GoogleYouTubeContracts.API.VideoAbuseReportReasons.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.VideoCategories` (struct)
- `GoogleYouTubeContracts.API.VideoCategories.Interface` (protocol)
- `GoogleYouTubeContracts.API.VideoCategories.Request` (enum)
- `GoogleYouTubeContracts.API.VideoCategories.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.VideoTrainability` (struct)
- `GoogleYouTubeContracts.API.VideoTrainability.Interface` (protocol)
- `GoogleYouTubeContracts.API.VideoTrainability.Request` (enum)
- `GoogleYouTubeContracts.API.VideoTrainability.Request.GetQuery` (struct)
- `GoogleYouTubeContracts.API.Videos` (struct)
- `GoogleYouTubeContracts.API.Videos.GetRating` (struct)
- `GoogleYouTubeContracts.API.Videos.GetRating.Interface` (protocol)
- `GoogleYouTubeContracts.API.Videos.GetRating.Request` (enum)
- `GoogleYouTubeContracts.API.Videos.GetRating.Request.GetQuery` (struct)
- `GoogleYouTubeContracts.API.Videos.Interface` (protocol)
- `GoogleYouTubeContracts.API.Videos.Rate` (struct)
- `GoogleYouTubeContracts.API.Videos.Rate.Interface` (protocol)
- `GoogleYouTubeContracts.API.Videos.Rate.Request` (enum)
- `GoogleYouTubeContracts.API.Videos.Rate.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.Videos.Rate.Request.CreateQuery.Rating` (enum)
- `GoogleYouTubeContracts.API.Videos.ReportAbuse` (struct)
- `GoogleYouTubeContracts.API.Videos.ReportAbuse.Interface` (protocol)
- `GoogleYouTubeContracts.API.Videos.ReportAbuse.Request` (enum)
- `GoogleYouTubeContracts.API.Videos.ReportAbuse.Request.Create` (struct)
- `GoogleYouTubeContracts.API.Videos.ReportAbuse.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.Videos.Request` (enum)
- `GoogleYouTubeContracts.API.Videos.Request.BatchGetStatsQuery` (struct)
- `GoogleYouTubeContracts.API.Videos.Request.Create` (struct)
- `GoogleYouTubeContracts.API.Videos.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.Videos.Request.DeleteQuery` (struct)
- `GoogleYouTubeContracts.API.Videos.Request.ListQuery` (struct)
- `GoogleYouTubeContracts.API.Videos.Request.ListQuery.Chart` (enum)
- `GoogleYouTubeContracts.API.Videos.Request.ListQuery.MyRating` (enum)
- `GoogleYouTubeContracts.API.Videos.Request.Replace` (struct)
- `GoogleYouTubeContracts.API.Videos.Request.ReplaceQuery` (struct)
- `GoogleYouTubeContracts.API.Videos.Upload` (struct)
- `GoogleYouTubeContracts.API.Videos.Upload.Interface` (protocol)
- `GoogleYouTubeContracts.API.Videos.Upload.Request` (enum)
- `GoogleYouTubeContracts.API.Videos.Upload.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.Watermarks` (struct)
- `GoogleYouTubeContracts.API.Watermarks.Interface` (protocol)
- `GoogleYouTubeContracts.API.Watermarks.Set` (struct)
- `GoogleYouTubeContracts.API.Watermarks.Set.Interface` (protocol)
- `GoogleYouTubeContracts.API.Watermarks.Set.Request` (enum)
- `GoogleYouTubeContracts.API.Watermarks.Set.Request.Create` (struct)
- `GoogleYouTubeContracts.API.Watermarks.Set.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.Watermarks.Set.Upload` (struct)
- `GoogleYouTubeContracts.API.Watermarks.Set.Upload.Interface` (protocol)
- `GoogleYouTubeContracts.API.Watermarks.Set.Upload.Request` (enum)
- `GoogleYouTubeContracts.API.Watermarks.Set.Upload.Request.CreateQuery` (struct)
- `GoogleYouTubeContracts.API.Watermarks.Unset` (struct)
- `GoogleYouTubeContracts.API.Watermarks.Unset.Interface` (protocol)
- `GoogleYouTubeContracts.API.Watermarks.Unset.Request` (enum)
- `GoogleYouTubeContracts.API.Watermarks.Unset.Request.CreateQuery` (struct)

## Operations

### `Google.YouTube.Uploads`

- `start(_:size:type:access:)`: `POST /`
- `send(_:range:bytes:)`: `PUT /`

### `GoogleYouTubeContracts.API.AbuseReports`

- `create(_:_:)`: `POST /`

### `GoogleYouTubeContracts.API.Activities`

- `list(_:)`: `GET /`

### `GoogleYouTubeContracts.API.Captions`

- `list(_:)`: `GET /`
- `create(_:_:)`: `POST /`
- `replace(_:_:)`: `PUT /`
- `delete(_:)`: `DELETE /`
- `get(id:_:)`: `GET /`

### `GoogleYouTubeContracts.API.Captions.Upload`

- `create(_:_:)`: `POST /`
- `replace(_:_:)`: `PUT /`

### `GoogleYouTubeContracts.API.ChannelBanners.Insert`

- `create(_:_:)`: `POST /`

### `GoogleYouTubeContracts.API.ChannelBanners.Insert.Upload`

- `create(_:_:)`: `POST /`

### `GoogleYouTubeContracts.API.ChannelSections`

- `list(_:)`: `GET /`
- `create(_:_:)`: `POST /`
- `replace(_:_:)`: `PUT /`
- `delete(_:)`: `DELETE /`

### `GoogleYouTubeContracts.API.Channels`

- `list(_:)`: `GET /`
- `replace(_:_:)`: `PUT /`

### `GoogleYouTubeContracts.API.CommentThreads`

- `list(_:)`: `GET /`
- `create(_:_:)`: `POST /`

### `GoogleYouTubeContracts.API.Comments`

- `list(_:)`: `GET /`
- `create(_:_:)`: `POST /`
- `replace(_:_:)`: `PUT /`
- `delete(_:)`: `DELETE /`

### `GoogleYouTubeContracts.API.Comments.MarkAsSpam`

- `create(_:)`: `POST /`

### `GoogleYouTubeContracts.API.Comments.SetModerationStatus`

- `create(_:)`: `POST /`

### `GoogleYouTubeContracts.API.I18nLanguages`

- `list(_:)`: `GET /`

### `GoogleYouTubeContracts.API.I18nRegions`

- `list(_:)`: `GET /`

### `GoogleYouTubeContracts.API.LiveBroadcasts`

- `list(_:)`: `GET /`
- `create(_:_:)`: `POST /`
- `replace(_:_:)`: `PUT /`
- `delete(_:)`: `DELETE /`

### `GoogleYouTubeContracts.API.LiveBroadcasts.Bind`

- `create(_:)`: `POST /`

### `GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint`

- `create(_:_:)`: `POST /`

### `GoogleYouTubeContracts.API.LiveBroadcasts.Transition`

- `create(_:)`: `POST /`

### `GoogleYouTubeContracts.API.LiveChat.Bans`

- `create(_:_:)`: `POST /`
- `delete(_:)`: `DELETE /`

### `GoogleYouTubeContracts.API.LiveChat.Messages`

- `list(_:)`: `GET /`
- `create(_:_:)`: `POST /`
- `delete(_:)`: `DELETE /`

### `GoogleYouTubeContracts.API.LiveChat.Messages.Stream`

- `get(_:)`: `GET /`

### `GoogleYouTubeContracts.API.LiveChat.Messages.Transition`

- `create(_:)`: `POST /`

### `GoogleYouTubeContracts.API.LiveChat.Moderators`

- `list(_:)`: `GET /`
- `create(_:_:)`: `POST /`
- `delete(_:)`: `DELETE /`

### `GoogleYouTubeContracts.API.LiveStreams`

- `list(_:)`: `GET /`
- `create(_:_:)`: `POST /`
- `replace(_:_:)`: `PUT /`
- `delete(_:)`: `DELETE /`

### `GoogleYouTubeContracts.API.Members`

- `list(_:)`: `GET /`

### `GoogleYouTubeContracts.API.MembershipsLevels`

- `list(_:)`: `GET /`

### `GoogleYouTubeContracts.API.PlaylistImages`

- `list(_:)`: `GET /`
- `create(_:_:)`: `POST /`
- `replace(_:_:)`: `PUT /`
- `delete(_:)`: `DELETE /`

### `GoogleYouTubeContracts.API.PlaylistImages.Upload`

- `create(_:_:)`: `POST /`
- `replace(_:_:)`: `PUT /`

### `GoogleYouTubeContracts.API.PlaylistItems`

- `list(_:)`: `GET /`
- `create(_:_:)`: `POST /`
- `replace(_:_:)`: `PUT /`
- `delete(_:)`: `DELETE /`

### `GoogleYouTubeContracts.API.Playlists`

- `list(_:)`: `GET /`
- `create(_:_:)`: `POST /`
- `replace(_:_:)`: `PUT /`
- `delete(_:)`: `DELETE /`

### `GoogleYouTubeContracts.API.Search`

- `list(_:)`: `GET /`

### `GoogleYouTubeContracts.API.Subscriptions`

- `list(_:)`: `GET /`
- `create(_:_:)`: `POST /`
- `delete(_:)`: `DELETE /`

### `GoogleYouTubeContracts.API.SuperChatEvents`

- `list(_:)`: `GET /`

### `GoogleYouTubeContracts.API.Tests`

- `create(_:_:)`: `POST /`

### `GoogleYouTubeContracts.API.ThirdPartyLinks`

- `list(_:)`: `GET /`
- `create(_:_:)`: `POST /`
- `replace(_:_:)`: `PUT /`
- `delete(_:)`: `DELETE /`

### `GoogleYouTubeContracts.API.Thumbnails.Set`

- `create(_:)`: `POST /`

### `GoogleYouTubeContracts.API.Thumbnails.Set.Upload`

- `create(_:_:)`: `POST /`

### `GoogleYouTubeContracts.API.VideoAbuseReportReasons`

- `list(_:)`: `GET /`

### `GoogleYouTubeContracts.API.VideoCategories`

- `list(_:)`: `GET /`

### `GoogleYouTubeContracts.API.VideoTrainability`

- `get(_:)`: `GET /`

### `GoogleYouTubeContracts.API.Videos`

- `batchGetStats(_:)`: `GET /`
- `list(_:)`: `GET /`
- `create(_:_:)`: `POST /`
- `replace(_:_:)`: `PUT /`
- `delete(_:)`: `DELETE /`

### `GoogleYouTubeContracts.API.Videos.GetRating`

- `get(_:)`: `GET /`

### `GoogleYouTubeContracts.API.Videos.Rate`

- `create(_:)`: `POST /`

### `GoogleYouTubeContracts.API.Videos.ReportAbuse`

- `create(_:_:)`: `POST /`

### `GoogleYouTubeContracts.API.Videos.Upload`

- `create(_:_:)`: `POST /`

### `GoogleYouTubeContracts.API.Watermarks.Set`

- `create(_:_:)`: `POST /`

### `GoogleYouTubeContracts.API.Watermarks.Set.Upload`

- `create(_:_:)`: `POST /`

### `GoogleYouTubeContracts.API.Watermarks.Unset`

- `create(_:)`: `POST /`

## Laws

- `Google.YouTube.API.Laws.answers(_:_:at:as:)`
- `Google.YouTube.API.Laws.reads(_:)`

## Notice

The contracts and types in the `Generated` folders under `Sources` are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own discovery document. That document, `Tests/Fixtures/discovery.json`, is `discoveries/youtube.v3.json` of [discovery-artifact-manager](https://github.com/googleapis/discovery-artifact-manager/blob/74974bffca749de796f2156a42beba36873053a6/discoveries/youtube.v3.json) at commit `74974bf`, fetched on 25 December 2026, unchanged. The file keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add. To write the files again:

```
swift run --traits Generator "Google YouTube Generator" generate
```
