# google-youtube

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

Upload a video to YouTube over an HTTP client: consent, an access token, a resumable upload in parts, and making the video public.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-youtube", branch: "main")`
- `.product(name: "Google YouTube", package: "google-youtube")`
- `.product(name: "Google YouTube HTTP Client", package: "google-youtube")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google YouTube Test Support", package: "google-youtube")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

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

### Google_YouTube_Test_Support

- `Google.YouTube.Holding` (class)
- `GoogleYouTubeContracts.API.Laws` (enum)

### Google_YouTube_Types

- `Google.YouTube` (enum)
- `Google.YouTube.AbuseReport` (struct)
- `Google.YouTube.AbuseType` (struct)
- `Google.YouTube.AccessPolicy` (struct)
- `Google.YouTube.Activity` (struct)
- `Google.YouTube.ActivityContentDetails` (struct)
- `Google.YouTube.ActivityContentDetailsBulletin` (struct)
- `Google.YouTube.ActivityContentDetailsChannelItem` (struct)
- `Google.YouTube.ActivityContentDetailsComment` (struct)
- `Google.YouTube.ActivityContentDetailsPlaylistItem` (struct)
- `Google.YouTube.ActivityContentDetailsPromotedItem` (struct)
- `Google.YouTube.ActivityContentDetailsPromotedItem.CtaType` (enum)
- `Google.YouTube.ActivityContentDetailsRecommendation` (struct)
- `Google.YouTube.ActivityContentDetailsRecommendation.Reason` (enum)
- `Google.YouTube.ActivityContentDetailsSocial` (struct)
- `Google.YouTube.ActivityContentDetailsSocial.TypeValue` (enum)
- `Google.YouTube.ActivityContentDetailsSubscription` (struct)
- `Google.YouTube.ActivityContentDetailsUpload` (struct)
- `Google.YouTube.ActivityListResponse` (struct)
- `Google.YouTube.ActivitySnippet` (struct)
- `Google.YouTube.ActivitySnippet.TypeValue` (enum)
- `Google.YouTube.AvailabilityConfig` (struct)
- `Google.YouTube.AvailabilityConfigGlobalConfig` (struct)
- `Google.YouTube.AvailabilityConfigRegionsConfig` (struct)
- `Google.YouTube.AvailabilityConfigRegionsConfigRegionInterval` (struct)
- `Google.YouTube.BatchGetStatsResponse` (struct)
- `Google.YouTube.BrandPartner` (struct)
- `Google.YouTube.Caption` (struct)
- `Google.YouTube.CaptionListResponse` (struct)
- `Google.YouTube.CaptionSnippet` (struct)
- `Google.YouTube.CaptionSnippet.AudioTrackType` (enum)
- `Google.YouTube.CaptionSnippet.FailureReason` (enum)
- `Google.YouTube.CaptionSnippet.Status` (enum)
- `Google.YouTube.CaptionSnippet.TrackKind` (enum)
- `Google.YouTube.CdnSettings` (struct)
- `Google.YouTube.CdnSettings.FrameRate` (enum)
- `Google.YouTube.CdnSettings.IngestionType` (enum)
- `Google.YouTube.CdnSettings.Resolution` (enum)
- `Google.YouTube.Channel` (struct)
- `Google.YouTube.ChannelAuditDetails` (struct)
- `Google.YouTube.ChannelBannerResource` (struct)
- `Google.YouTube.ChannelBrandingSettings` (struct)
- `Google.YouTube.ChannelContentDetails` (struct)
- `Google.YouTube.ChannelContentDetails.RelatedPlaylists` (struct)
- `Google.YouTube.ChannelContentOwnerDetails` (struct)
- `Google.YouTube.ChannelConversionPing` (struct)
- `Google.YouTube.ChannelConversionPing.Context` (enum)
- `Google.YouTube.ChannelConversionPings` (struct)
- `Google.YouTube.ChannelListResponse` (struct)
- `Google.YouTube.ChannelLocalization` (struct)
- `Google.YouTube.ChannelProfileDetails` (struct)
- `Google.YouTube.ChannelSection` (struct)
- `Google.YouTube.ChannelSectionContentDetails` (struct)
- `Google.YouTube.ChannelSectionListResponse` (struct)
- `Google.YouTube.ChannelSectionLocalization` (struct)
- `Google.YouTube.ChannelSectionSnippet` (struct)
- `Google.YouTube.ChannelSectionSnippet.Style` (enum)
- `Google.YouTube.ChannelSectionSnippet.TypeValue` (enum)
- `Google.YouTube.ChannelSectionTargeting` (struct)
- `Google.YouTube.ChannelSettings` (struct)
- `Google.YouTube.ChannelSnippet` (struct)
- `Google.YouTube.ChannelStatistics` (struct)
- `Google.YouTube.ChannelStatus` (struct)
- `Google.YouTube.ChannelStatus.LongUploadsStatus` (enum)
- `Google.YouTube.ChannelStatus.PrivacyStatus` (enum)
- `Google.YouTube.ChannelToAffiliateProgramLinkDetails` (struct)
- `Google.YouTube.ChannelToAffiliateProgramLinkDetails.ProgramStatus` (enum)
- `Google.YouTube.ChannelToStoreLinkDetails` (struct)
- `Google.YouTube.ChannelToStoreLinkDetailsBillingDetails` (struct)
- `Google.YouTube.ChannelToStoreLinkDetailsBillingDetails.BillingStatus` (enum)
- `Google.YouTube.ChannelToStoreLinkDetailsMerchantAffiliateProgramDetails` (struct)
- `Google.YouTube.ChannelToStoreLinkDetailsMerchantAffiliateProgramDetails.Status` (enum)
- `Google.YouTube.ChannelTopicDetails` (struct)
- `Google.YouTube.Comment` (struct)
- `Google.YouTube.CommentListResponse` (struct)
- `Google.YouTube.CommentSnippet` (struct)
- `Google.YouTube.CommentSnippet.ModerationStatus` (enum)
- `Google.YouTube.CommentSnippet.ViewerRating` (enum)
- `Google.YouTube.CommentSnippetAuthorChannelId` (struct)
- `Google.YouTube.CommentThread` (struct)
- `Google.YouTube.CommentThreadListResponse` (struct)
- `Google.YouTube.CommentThreadReplies` (struct)
- `Google.YouTube.CommentThreadSnippet` (struct)
- `Google.YouTube.ContentRating` (struct)
- `Google.YouTube.ContentRating.AcbRating` (enum)
- `Google.YouTube.ContentRating.AgcomRating` (enum)
- `Google.YouTube.ContentRating.AnatelRating` (enum)
- `Google.YouTube.ContentRating.BbfcRating` (enum)
- `Google.YouTube.ContentRating.BfvcRating` (enum)
- `Google.YouTube.ContentRating.BmukkRating` (enum)
- `Google.YouTube.ContentRating.CatvRating` (enum)
- `Google.YouTube.ContentRating.CatvfrRating` (enum)
- `Google.YouTube.ContentRating.CbfcRating` (enum)
- `Google.YouTube.ContentRating.CccRating` (enum)
- `Google.YouTube.ContentRating.CceRating` (enum)
- `Google.YouTube.ContentRating.ChfilmRating` (enum)
- `Google.YouTube.ContentRating.ChvrsRating` (enum)
- `Google.YouTube.ContentRating.CicfRating` (enum)
- `Google.YouTube.ContentRating.CnaRating` (enum)
- `Google.YouTube.ContentRating.CncRating` (enum)
- `Google.YouTube.ContentRating.CsaRating` (enum)
- `Google.YouTube.ContentRating.CscfRating` (enum)
- `Google.YouTube.ContentRating.CzfilmRating` (enum)
- `Google.YouTube.ContentRating.DjctqRating` (enum)
- `Google.YouTube.ContentRating.DjctqRatingReasons` (enum)
- `Google.YouTube.ContentRating.EcbmctRating` (enum)
- `Google.YouTube.ContentRating.EefilmRating` (enum)
- `Google.YouTube.ContentRating.EgfilmRating` (enum)
- `Google.YouTube.ContentRating.EirinRating` (enum)
- `Google.YouTube.ContentRating.FcbmRating` (enum)
- `Google.YouTube.ContentRating.FcoRating` (enum)
- `Google.YouTube.ContentRating.FmocRating` (enum)
- `Google.YouTube.ContentRating.FpbRating` (enum)
- `Google.YouTube.ContentRating.FpbRatingReasons` (enum)
- `Google.YouTube.ContentRating.FskRating` (enum)
- `Google.YouTube.ContentRating.GrfilmRating` (enum)
- `Google.YouTube.ContentRating.IcaaRating` (enum)
- `Google.YouTube.ContentRating.IfcoRating` (enum)
- `Google.YouTube.ContentRating.IlfilmRating` (enum)
- `Google.YouTube.ContentRating.IncaaRating` (enum)
- `Google.YouTube.ContentRating.KfcbRating` (enum)
- `Google.YouTube.ContentRating.KijkwijzerRating` (enum)
- `Google.YouTube.ContentRating.KmrbRating` (enum)
- `Google.YouTube.ContentRating.LsfRating` (enum)
- `Google.YouTube.ContentRating.MccaaRating` (enum)
- `Google.YouTube.ContentRating.MccypRating` (enum)
- `Google.YouTube.ContentRating.McstRating` (enum)
- `Google.YouTube.ContentRating.MdaRating` (enum)
- `Google.YouTube.ContentRating.MedietilsynetRating` (enum)
- `Google.YouTube.ContentRating.MekuRating` (enum)
- `Google.YouTube.ContentRating.MenaMpaaRating` (enum)
- `Google.YouTube.ContentRating.MibacRating` (enum)
- `Google.YouTube.ContentRating.MocRating` (enum)
- `Google.YouTube.ContentRating.MoctwRating` (enum)
- `Google.YouTube.ContentRating.MpaaRating` (enum)
- `Google.YouTube.ContentRating.MpaatRating` (enum)
- `Google.YouTube.ContentRating.MtrcbRating` (enum)
- `Google.YouTube.ContentRating.NbcRating` (enum)
- `Google.YouTube.ContentRating.NbcplRating` (enum)
- `Google.YouTube.ContentRating.NfrcRating` (enum)
- `Google.YouTube.ContentRating.NfvcbRating` (enum)
- `Google.YouTube.ContentRating.NkclvRating` (enum)
- `Google.YouTube.ContentRating.NmcRating` (enum)
- `Google.YouTube.ContentRating.OflcRating` (enum)
- `Google.YouTube.ContentRating.PefilmRating` (enum)
- `Google.YouTube.ContentRating.RcnofRating` (enum)
- `Google.YouTube.ContentRating.ResorteviolenciaRating` (enum)
- `Google.YouTube.ContentRating.RtcRating` (enum)
- `Google.YouTube.ContentRating.RteRating` (enum)
- `Google.YouTube.ContentRating.RussiaRating` (enum)
- `Google.YouTube.ContentRating.SkfilmRating` (enum)
- `Google.YouTube.ContentRating.SmaisRating` (enum)
- `Google.YouTube.ContentRating.SmsaRating` (enum)
- `Google.YouTube.ContentRating.TvpgRating` (enum)
- `Google.YouTube.ContentRating.YtRating` (enum)
- `Google.YouTube.Cuepoint` (struct)
- `Google.YouTube.Cuepoint.CueType` (enum)
- `Google.YouTube.CuepointSchedule` (struct)
- `Google.YouTube.CuepointSchedule.ScheduleStrategy` (enum)
- `Google.YouTube.Entity` (struct)
- `Google.YouTube.GeoPoint` (struct)
- `Google.YouTube.I18nLanguage` (struct)
- `Google.YouTube.I18nLanguageListResponse` (struct)
- `Google.YouTube.I18nLanguageSnippet` (struct)
- `Google.YouTube.I18nRegion` (struct)
- `Google.YouTube.I18nRegionListResponse` (struct)
- `Google.YouTube.I18nRegionSnippet` (struct)
- `Google.YouTube.ImageSettings` (struct)
- `Google.YouTube.IngestionInfo` (struct)
- `Google.YouTube.Interval` (struct)
- `Google.YouTube.InvideoPosition` (struct)
- `Google.YouTube.InvideoPosition.CornerPosition` (enum)
- `Google.YouTube.InvideoTiming` (struct)
- `Google.YouTube.InvideoTiming.TypeValue` (enum)
- `Google.YouTube.LanguageTag` (struct)
- `Google.YouTube.LevelDetails` (struct)
- `Google.YouTube.LiveBroadcast` (struct)
- `Google.YouTube.LiveBroadcastContentDetails` (struct)
- `Google.YouTube.LiveBroadcastContentDetails.ClosedCaptionsType` (enum)
- `Google.YouTube.LiveBroadcastContentDetails.LatencyPreference` (enum)
- `Google.YouTube.LiveBroadcastContentDetails.Projection` (enum)
- `Google.YouTube.LiveBroadcastContentDetails.StereoLayout` (enum)
- `Google.YouTube.LiveBroadcastListResponse` (struct)
- `Google.YouTube.LiveBroadcastMonetizationDetails` (struct)
- `Google.YouTube.LiveBroadcastSnippet` (struct)
- `Google.YouTube.LiveBroadcastStatistics` (struct)
- `Google.YouTube.LiveBroadcastStatus` (struct)
- `Google.YouTube.LiveBroadcastStatus.LifeCycleStatus` (enum)
- `Google.YouTube.LiveBroadcastStatus.LiveBroadcastPriority` (enum)
- `Google.YouTube.LiveBroadcastStatus.PrivacyStatus` (enum)
- `Google.YouTube.LiveBroadcastStatus.RecordingStatus` (enum)
- `Google.YouTube.LiveChatBan` (struct)
- `Google.YouTube.LiveChatBanSnippet` (struct)
- `Google.YouTube.LiveChatBanSnippet.TypeValue` (enum)
- `Google.YouTube.LiveChatFanFundingEventDetails` (struct)
- `Google.YouTube.LiveChatGiftDetails` (struct)
- `Google.YouTube.LiveChatGiftMembershipReceivedDetails` (struct)
- `Google.YouTube.LiveChatMemberMilestoneChatDetails` (struct)
- `Google.YouTube.LiveChatMembershipGiftingDetails` (struct)
- `Google.YouTube.LiveChatMessage` (struct)
- `Google.YouTube.LiveChatMessageAuthorDetails` (struct)
- `Google.YouTube.LiveChatMessageDeletedDetails` (struct)
- `Google.YouTube.LiveChatMessageListResponse` (struct)
- `Google.YouTube.LiveChatMessageRetractedDetails` (struct)
- `Google.YouTube.LiveChatMessageSnippet` (struct)
- `Google.YouTube.LiveChatMessageSnippet.TypeValue` (enum)
- `Google.YouTube.LiveChatModerator` (struct)
- `Google.YouTube.LiveChatModeratorListResponse` (struct)
- `Google.YouTube.LiveChatModeratorSnippet` (struct)
- `Google.YouTube.LiveChatNewSponsorDetails` (struct)
- `Google.YouTube.LiveChatPollDetails` (struct)
- `Google.YouTube.LiveChatPollDetails.Status` (enum)
- `Google.YouTube.LiveChatPollDetailsPollMetadata` (struct)
- `Google.YouTube.LiveChatPollDetailsPollMetadataPollOption` (struct)
- `Google.YouTube.LiveChatSuperChatDetails` (struct)
- `Google.YouTube.LiveChatSuperStickerDetails` (struct)
- `Google.YouTube.LiveChatTextMessageDetails` (struct)
- `Google.YouTube.LiveChatUserBannedMessageDetails` (struct)
- `Google.YouTube.LiveChatUserBannedMessageDetails.BanType` (enum)
- `Google.YouTube.LiveStream` (struct)
- `Google.YouTube.LiveStreamConfigurationIssue` (struct)
- `Google.YouTube.LiveStreamConfigurationIssue.Severity` (enum)
- `Google.YouTube.LiveStreamConfigurationIssue.TypeValue` (enum)
- `Google.YouTube.LiveStreamContentDetails` (struct)
- `Google.YouTube.LiveStreamHealthStatus` (struct)
- `Google.YouTube.LiveStreamHealthStatus.Status` (enum)
- `Google.YouTube.LiveStreamListResponse` (struct)
- `Google.YouTube.LiveStreamSnippet` (struct)
- `Google.YouTube.LiveStreamStatus` (struct)
- `Google.YouTube.LiveStreamStatus.StreamStatus` (enum)
- `Google.YouTube.LocalizedProperty` (struct)
- `Google.YouTube.LocalizedString` (struct)
- `Google.YouTube.Member` (struct)
- `Google.YouTube.MemberListResponse` (struct)
- `Google.YouTube.MemberSnippet` (struct)
- `Google.YouTube.MembershipsDetails` (struct)
- `Google.YouTube.MembershipsDuration` (struct)
- `Google.YouTube.MembershipsDurationAtLevel` (struct)
- `Google.YouTube.MembershipsLevel` (struct)
- `Google.YouTube.MembershipsLevelListResponse` (struct)
- `Google.YouTube.MembershipsLevelSnippet` (struct)
- `Google.YouTube.MonitorStreamInfo` (struct)
- `Google.YouTube.PageInfo` (struct)
- `Google.YouTube.Playlist` (struct)
- `Google.YouTube.PlaylistContentDetails` (struct)
- `Google.YouTube.PlaylistImage` (struct)
- `Google.YouTube.PlaylistImageListResponse` (struct)
- `Google.YouTube.PlaylistImageSnippet` (struct)
- `Google.YouTube.PlaylistItem` (struct)
- `Google.YouTube.PlaylistItemContentDetails` (struct)
- `Google.YouTube.PlaylistItemListResponse` (struct)
- `Google.YouTube.PlaylistItemSnippet` (struct)
- `Google.YouTube.PlaylistItemStatus` (struct)
- `Google.YouTube.PlaylistItemStatus.PrivacyStatus` (enum)
- `Google.YouTube.PlaylistListResponse` (struct)
- `Google.YouTube.PlaylistLocalization` (struct)
- `Google.YouTube.PlaylistPlayer` (struct)
- `Google.YouTube.PlaylistSnippet` (struct)
- `Google.YouTube.PlaylistStatus` (struct)
- `Google.YouTube.PlaylistStatus.PodcastStatus` (enum)
- `Google.YouTube.PlaylistStatus.PrivacyStatus` (enum)
- `Google.YouTube.PropertyValue` (struct)
- `Google.YouTube.RelatedEntity` (struct)
- `Google.YouTube.ResourceId` (struct)
- `Google.YouTube.SearchListResponse` (struct)
- `Google.YouTube.SearchResult` (struct)
- `Google.YouTube.SearchResultSnippet` (struct)
- `Google.YouTube.SearchResultSnippet.LiveBroadcastContent` (enum)
- `Google.YouTube.Subscription` (struct)
- `Google.YouTube.SubscriptionContentDetails` (struct)
- `Google.YouTube.SubscriptionContentDetails.ActivityType` (enum)
- `Google.YouTube.SubscriptionListResponse` (struct)
- `Google.YouTube.SubscriptionSnippet` (struct)
- `Google.YouTube.SubscriptionSubscriberSnippet` (struct)
- `Google.YouTube.SuperChatEvent` (struct)
- `Google.YouTube.SuperChatEventListResponse` (struct)
- `Google.YouTube.SuperChatEventSnippet` (struct)
- `Google.YouTube.SuperStickerMetadata` (struct)
- `Google.YouTube.TestItem` (struct)
- `Google.YouTube.ThirdPartyLink` (struct)
- `Google.YouTube.ThirdPartyLinkListResponse` (struct)
- `Google.YouTube.ThirdPartyLinkSnippet` (struct)
- `Google.YouTube.ThirdPartyLinkSnippet.TypeValue` (enum)
- `Google.YouTube.ThirdPartyLinkStatus` (struct)
- `Google.YouTube.ThirdPartyLinkStatus.LinkStatus` (enum)
- `Google.YouTube.Thumbnail` (struct)
- `Google.YouTube.ThumbnailDetails` (struct)
- `Google.YouTube.ThumbnailSetResponse` (struct)
- `Google.YouTube.Video` (struct)
- `Google.YouTube.VideoAbuseReportReason` (struct)
- `Google.YouTube.VideoAbuseReportReasonListResponse` (struct)
- `Google.YouTube.VideoAbuseReportReasonSnippet` (struct)
- `Google.YouTube.VideoAbuseReportSecondaryReason` (struct)
- `Google.YouTube.VideoAgeGating` (struct)
- `Google.YouTube.VideoAgeGating.VideoGameRating` (enum)
- `Google.YouTube.VideoCategory` (struct)
- `Google.YouTube.VideoCategoryListResponse` (struct)
- `Google.YouTube.VideoCategorySnippet` (struct)
- `Google.YouTube.VideoContentDetails` (struct)
- `Google.YouTube.VideoContentDetails.Caption` (enum)
- `Google.YouTube.VideoContentDetails.Definition` (enum)
- `Google.YouTube.VideoContentDetails.Projection` (enum)
- `Google.YouTube.VideoContentDetailsRegionRestriction` (struct)
- `Google.YouTube.VideoFileDetails` (struct)
- `Google.YouTube.VideoFileDetails.FileType` (enum)
- `Google.YouTube.VideoFileDetailsAudioStream` (struct)
- `Google.YouTube.VideoFileDetailsVideoStream` (struct)
- `Google.YouTube.VideoFileDetailsVideoStream.Rotation` (enum)
- `Google.YouTube.VideoGetRatingResponse` (struct)
- `Google.YouTube.VideoListResponse` (struct)
- `Google.YouTube.VideoLiveStreamingDetails` (struct)
- `Google.YouTube.VideoLocalization` (struct)
- `Google.YouTube.VideoMonetizationDetails` (struct)
- `Google.YouTube.VideoPaidProductPlacementDetails` (struct)
- `Google.YouTube.VideoPlayer` (struct)
- `Google.YouTube.VideoProcessingDetails` (struct)
- `Google.YouTube.VideoProcessingDetails.ProcessingFailureReason` (enum)
- `Google.YouTube.VideoProcessingDetails.ProcessingStatus` (enum)
- `Google.YouTube.VideoProcessingDetailsProcessingProgress` (struct)
- `Google.YouTube.VideoRating` (struct)
- `Google.YouTube.VideoRating.Rating` (enum)
- `Google.YouTube.VideoRecordingDetails` (struct)
- `Google.YouTube.VideoSnippet` (struct)
- `Google.YouTube.VideoSnippet.LiveBroadcastContent` (enum)
- `Google.YouTube.VideoStat` (struct)
- `Google.YouTube.VideoStatistics` (struct)
- `Google.YouTube.VideoStatsContentDetails` (struct)
- `Google.YouTube.VideoStatsSnippet` (struct)
- `Google.YouTube.VideoStatsStatistics` (struct)
- `Google.YouTube.VideoStatus` (struct)
- `Google.YouTube.VideoStatus.FailureReason` (enum)
- `Google.YouTube.VideoStatus.License` (enum)
- `Google.YouTube.VideoStatus.PrivacyStatus` (enum)
- `Google.YouTube.VideoStatus.RejectionReason` (enum)
- `Google.YouTube.VideoStatus.UploadStatus` (enum)
- `Google.YouTube.VideoSuggestions` (struct)
- `Google.YouTube.VideoSuggestions.EditorSuggestions` (enum)
- `Google.YouTube.VideoSuggestions.ProcessingErrors` (enum)
- `Google.YouTube.VideoSuggestions.ProcessingHints` (enum)
- `Google.YouTube.VideoSuggestions.ProcessingWarnings` (enum)
- `Google.YouTube.VideoSuggestionsTagSuggestion` (struct)
- `Google.YouTube.VideoTopicDetails` (struct)
- `Google.YouTube.VideoTrainability` (struct)
- `Google.YouTube.WatchSettings` (struct)

## Operations

### `Google.YouTube.Uploads`

- `start(_:size:type:access:)`: `POST`, route not read
- `send(_:range:bytes:)`: `PUT`, route not read

### `GoogleYouTubeContracts.API.AbuseReports`

- `create(_:_:)`: `POST /youtube/v3/abuseReports`

### `GoogleYouTubeContracts.API.Activities`

- `list(_:)`: `GET /youtube/v3/activities`

### `GoogleYouTubeContracts.API.Captions`

- `list(_:)`: `GET /youtube/v3/captions`
- `create(_:_:)`: `POST /youtube/v3/captions`
- `replace(_:_:)`: `PUT /youtube/v3/captions`
- `delete(_:)`: `DELETE /youtube/v3/captions`
- `get(id:_:)`: `GET /youtube/v3/captions/{id}`

### `GoogleYouTubeContracts.API.Captions.Upload`

- `create(_:_:)`: `POST /upload/youtube/v3/captions?uploadType=media`
- `replace(_:_:)`: `PUT /upload/youtube/v3/captions?uploadType=media`

### `GoogleYouTubeContracts.API.ChannelBanners.Insert`

- `create(_:_:)`: `POST /youtube/v3/channelBanners/insert`

### `GoogleYouTubeContracts.API.ChannelBanners.Insert.Upload`

- `create(_:_:)`: `POST /upload/youtube/v3/channelBanners/insert?uploadType=media`

### `GoogleYouTubeContracts.API.ChannelSections`

- `list(_:)`: `GET /youtube/v3/channelSections`
- `create(_:_:)`: `POST /youtube/v3/channelSections`
- `replace(_:_:)`: `PUT /youtube/v3/channelSections`
- `delete(_:)`: `DELETE /youtube/v3/channelSections`

### `GoogleYouTubeContracts.API.Channels`

- `list(_:)`: `GET /youtube/v3/channels`
- `replace(_:_:)`: `PUT /youtube/v3/channels`

### `GoogleYouTubeContracts.API.CommentThreads`

- `list(_:)`: `GET /youtube/v3/commentThreads`
- `create(_:_:)`: `POST /youtube/v3/commentThreads`

### `GoogleYouTubeContracts.API.Comments`

- `list(_:)`: `GET /youtube/v3/comments`
- `create(_:_:)`: `POST /youtube/v3/comments`
- `replace(_:_:)`: `PUT /youtube/v3/comments`
- `delete(_:)`: `DELETE /youtube/v3/comments`

### `GoogleYouTubeContracts.API.Comments.MarkAsSpam`

- `create(_:)`: `POST /youtube/v3/comments/markAsSpam`

### `GoogleYouTubeContracts.API.Comments.SetModerationStatus`

- `create(_:)`: `POST /youtube/v3/comments/setModerationStatus`

### `GoogleYouTubeContracts.API.I18nLanguages`

- `list(_:)`: `GET /youtube/v3/i18nLanguages`

### `GoogleYouTubeContracts.API.I18nRegions`

- `list(_:)`: `GET /youtube/v3/i18nRegions`

### `GoogleYouTubeContracts.API.LiveBroadcasts`

- `list(_:)`: `GET /youtube/v3/liveBroadcasts`
- `create(_:_:)`: `POST /youtube/v3/liveBroadcasts`
- `replace(_:_:)`: `PUT /youtube/v3/liveBroadcasts`
- `delete(_:)`: `DELETE /youtube/v3/liveBroadcasts`

### `GoogleYouTubeContracts.API.LiveBroadcasts.Bind`

- `create(_:)`: `POST /youtube/v3/liveBroadcasts/bind`

### `GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint`

- `create(_:_:)`: `POST /youtube/v3/liveBroadcasts/cuepoint`

### `GoogleYouTubeContracts.API.LiveBroadcasts.Transition`

- `create(_:)`: `POST /youtube/v3/liveBroadcasts/transition`

### `GoogleYouTubeContracts.API.LiveChat.Bans`

- `create(_:_:)`: `POST /youtube/v3/liveChat/bans`
- `delete(_:)`: `DELETE /youtube/v3/liveChat/bans`

### `GoogleYouTubeContracts.API.LiveChat.Messages`

- `list(_:)`: `GET /youtube/v3/liveChat/messages`
- `create(_:_:)`: `POST /youtube/v3/liveChat/messages`
- `delete(_:)`: `DELETE /youtube/v3/liveChat/messages`

### `GoogleYouTubeContracts.API.LiveChat.Messages.Stream`

- `get(_:)`: `GET /youtube/v3/liveChat/messages/stream`

### `GoogleYouTubeContracts.API.LiveChat.Messages.Transition`

- `create(_:)`: `POST /youtube/v3/liveChat/messages/transition`

### `GoogleYouTubeContracts.API.LiveChat.Moderators`

- `list(_:)`: `GET /youtube/v3/liveChat/moderators`
- `create(_:_:)`: `POST /youtube/v3/liveChat/moderators`
- `delete(_:)`: `DELETE /youtube/v3/liveChat/moderators`

### `GoogleYouTubeContracts.API.LiveStreams`

- `list(_:)`: `GET /youtube/v3/liveStreams`
- `create(_:_:)`: `POST /youtube/v3/liveStreams`
- `replace(_:_:)`: `PUT /youtube/v3/liveStreams`
- `delete(_:)`: `DELETE /youtube/v3/liveStreams`

### `GoogleYouTubeContracts.API.Members`

- `list(_:)`: `GET /youtube/v3/members`

### `GoogleYouTubeContracts.API.MembershipsLevels`

- `list(_:)`: `GET /youtube/v3/membershipsLevels`

### `GoogleYouTubeContracts.API.PlaylistImages`

- `list(_:)`: `GET /youtube/v3/playlistImages`
- `create(_:_:)`: `POST /youtube/v3/playlistImages`
- `replace(_:_:)`: `PUT /youtube/v3/playlistImages`
- `delete(_:)`: `DELETE /youtube/v3/playlistImages`

### `GoogleYouTubeContracts.API.PlaylistImages.Upload`

- `create(_:_:)`: `POST /upload/youtube/v3/playlistImages?uploadType=media`
- `replace(_:_:)`: `PUT /upload/youtube/v3/playlistImages?uploadType=media`

### `GoogleYouTubeContracts.API.PlaylistItems`

- `list(_:)`: `GET /youtube/v3/playlistItems`
- `create(_:_:)`: `POST /youtube/v3/playlistItems`
- `replace(_:_:)`: `PUT /youtube/v3/playlistItems`
- `delete(_:)`: `DELETE /youtube/v3/playlistItems`

### `GoogleYouTubeContracts.API.Playlists`

- `list(_:)`: `GET /youtube/v3/playlists`
- `create(_:_:)`: `POST /youtube/v3/playlists`
- `replace(_:_:)`: `PUT /youtube/v3/playlists`
- `delete(_:)`: `DELETE /youtube/v3/playlists`

### `GoogleYouTubeContracts.API.Search`

- `list(_:)`: `GET /youtube/v3/search`

### `GoogleYouTubeContracts.API.Subscriptions`

- `list(_:)`: `GET /youtube/v3/subscriptions`
- `create(_:_:)`: `POST /youtube/v3/subscriptions`
- `delete(_:)`: `DELETE /youtube/v3/subscriptions`

### `GoogleYouTubeContracts.API.SuperChatEvents`

- `list(_:)`: `GET /youtube/v3/superChatEvents`

### `GoogleYouTubeContracts.API.Tests`

- `create(_:_:)`: `POST /youtube/v3/tests`

### `GoogleYouTubeContracts.API.ThirdPartyLinks`

- `list(_:)`: `GET /youtube/v3/thirdPartyLinks`
- `create(_:_:)`: `POST /youtube/v3/thirdPartyLinks`
- `replace(_:_:)`: `PUT /youtube/v3/thirdPartyLinks`
- `delete(_:)`: `DELETE /youtube/v3/thirdPartyLinks`

### `GoogleYouTubeContracts.API.Thumbnails.Set`

- `create(_:)`: `POST /youtube/v3/thumbnails/set`

### `GoogleYouTubeContracts.API.Thumbnails.Set.Upload`

- `create(_:_:)`: `POST /upload/youtube/v3/thumbnails/set?uploadType=media`

### `GoogleYouTubeContracts.API.VideoAbuseReportReasons`

- `list(_:)`: `GET /youtube/v3/videoAbuseReportReasons`

### `GoogleYouTubeContracts.API.VideoCategories`

- `list(_:)`: `GET /youtube/v3/videoCategories`

### `GoogleYouTubeContracts.API.VideoTrainability`

- `get(_:)`: `GET /youtube/v3/videoTrainability`

### `GoogleYouTubeContracts.API.Videos`

- `batchGetStats(_:)`: `GET /youtube/v3/videos:batchGetStats`
- `list(_:)`: `GET /youtube/v3/videos`
- `create(_:_:)`: `POST /youtube/v3/videos`
- `replace(_:_:)`: `PUT /youtube/v3/videos`
- `delete(_:)`: `DELETE /youtube/v3/videos`

### `GoogleYouTubeContracts.API.Videos.GetRating`

- `get(_:)`: `GET /youtube/v3/videos/getRating`

### `GoogleYouTubeContracts.API.Videos.Rate`

- `create(_:)`: `POST /youtube/v3/videos/rate`

### `GoogleYouTubeContracts.API.Videos.ReportAbuse`

- `create(_:_:)`: `POST /youtube/v3/videos/reportAbuse`

### `GoogleYouTubeContracts.API.Videos.Upload`

- `create(_:_:)`: `POST /upload/youtube/v3/videos?uploadType=media`

### `GoogleYouTubeContracts.API.Watermarks.Set`

- `create(_:_:)`: `POST /youtube/v3/watermarks/set`

### `GoogleYouTubeContracts.API.Watermarks.Set.Upload`

- `create(_:_:)`: `POST /upload/youtube/v3/watermarks/set?uploadType=media`

### `GoogleYouTubeContracts.API.Watermarks.Unset`

- `create(_:)`: `POST /youtube/v3/watermarks/unset`

## Laws

- `Google.YouTube.API.Laws.answers(_:_:at:as:)`
- `Google.YouTube.API.Laws.reads(_:)`

## Notice

The contracts and types in the `Generated` folders under `Sources` are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own discovery document. That document, `Tests/Fixtures/discovery.json`, is `discoveries/youtube.v3.json` of [discovery-artifact-manager](https://github.com/googleapis/discovery-artifact-manager/blob/74974bffca749de796f2156a42beba36873053a6/discoveries/youtube.v3.json) at commit `74974bf`, fetched on 25 December 2026, unchanged. The file keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add. To write the files again:

```
swift run --traits Generator "Google YouTube Generator" generate
```
