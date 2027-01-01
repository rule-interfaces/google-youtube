#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_YouTube
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleYouTubeContracts.API.Captions.Upload.Multipart.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Captions.Upload.Multipart.route) }
            Self.record("GoogleYouTubeContracts.API.Captions.Upload.MultipartUpload.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Captions.Upload.MultipartUpload.route) }
            Self.record("GoogleYouTubeContracts.API.Captions.Upload.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Captions.Upload.Create.route) }
            Self.record("GoogleYouTubeContracts.API.Captions.Upload.Replace.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Captions.Upload.Replace.route) }
            Self.record("GoogleYouTubeContracts.API.Captions.Resumable.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Captions.Resumable.Create.route) }
            Self.record("GoogleYouTubeContracts.API.Captions.Resumable.Replace.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Captions.Resumable.Replace.route) }
            Self.record("GoogleYouTubeContracts.API.Captions.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Captions.List.route) }
            Self.record("GoogleYouTubeContracts.API.Captions.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Captions.Create.route) }
            Self.record("GoogleYouTubeContracts.API.Captions.Replace.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Captions.Replace.route) }
            Self.record("GoogleYouTubeContracts.API.Captions.Delete.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Captions.Delete.route) }
            Self.record("GoogleYouTubeContracts.API.Captions.Get.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Captions.Get.route) }
            Self.record("GoogleYouTubeContracts.API.ChannelBanners.Insert.Upload.Multipart.route", expected: 2) {
                Benchmark.consume(GoogleYouTubeContracts.API.ChannelBanners.Insert.Upload.Multipart.route)
            }
            Self.record("GoogleYouTubeContracts.API.ChannelBanners.Insert.Upload.Create.route", expected: 2) {
                Benchmark.consume(GoogleYouTubeContracts.API.ChannelBanners.Insert.Upload.Create.route)
            }
            Self.record("GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Create.route", expected: 2) {
                Benchmark.consume(GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Create.route)
            }
            Self.record("GoogleYouTubeContracts.API.ChannelBanners.Insert.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.ChannelBanners.Insert.Create.route) }
            Self.record("GoogleYouTubeContracts.API.PlaylistImages.Upload.Multipart.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.PlaylistImages.Upload.Multipart.route) }
            Self.record("GoogleYouTubeContracts.API.PlaylistImages.Upload.MultipartUpload.route", expected: 2) {
                Benchmark.consume(GoogleYouTubeContracts.API.PlaylistImages.Upload.MultipartUpload.route)
            }
            Self.record("GoogleYouTubeContracts.API.PlaylistImages.Upload.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.PlaylistImages.Upload.Create.route) }
            Self.record("GoogleYouTubeContracts.API.PlaylistImages.Upload.Replace.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.PlaylistImages.Upload.Replace.route) }
            Self.record("GoogleYouTubeContracts.API.PlaylistImages.Resumable.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.PlaylistImages.Resumable.Create.route) }
            Self.record("GoogleYouTubeContracts.API.PlaylistImages.Resumable.Replace.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.PlaylistImages.Resumable.Replace.route) }
            Self.record("GoogleYouTubeContracts.API.PlaylistImages.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.PlaylistImages.List.route) }
            Self.record("GoogleYouTubeContracts.API.PlaylistImages.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.PlaylistImages.Create.route) }
            Self.record("GoogleYouTubeContracts.API.PlaylistImages.Replace.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.PlaylistImages.Replace.route) }
            Self.record("GoogleYouTubeContracts.API.PlaylistImages.Delete.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.PlaylistImages.Delete.route) }
            Self.record("GoogleYouTubeContracts.API.Videos.Upload.Multipart.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Videos.Upload.Multipart.route) }
            Self.record("GoogleYouTubeContracts.API.Videos.Upload.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Videos.Upload.Create.route) }
            Self.record("GoogleYouTubeContracts.API.Videos.GetRating.Get.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Videos.GetRating.Get.route) }
            Self.record("GoogleYouTubeContracts.API.Videos.Resumable.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Videos.Resumable.Create.route) }
            Self.record("GoogleYouTubeContracts.API.Videos.Rate.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Videos.Rate.Create.route) }
            Self.record("GoogleYouTubeContracts.API.Videos.ReportAbuse.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Videos.ReportAbuse.Create.route) }
            Self.record("GoogleYouTubeContracts.API.Videos.BatchGetStats.route", expected: 3) { Benchmark.consume(GoogleYouTubeContracts.API.Videos.BatchGetStats.route) }
            Self.record("GoogleYouTubeContracts.API.Videos.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Videos.List.route) }
            Self.record("GoogleYouTubeContracts.API.Videos.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Videos.Create.route) }
            Self.record("GoogleYouTubeContracts.API.Videos.Replace.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Videos.Replace.route) }
            Self.record("GoogleYouTubeContracts.API.Videos.Delete.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Videos.Delete.route) }
            Self.record("GoogleYouTubeContracts.API.Watermarks.Set.Upload.Multipart.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Watermarks.Set.Upload.Multipart.route) }
            Self.record("GoogleYouTubeContracts.API.Watermarks.Set.Upload.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Watermarks.Set.Upload.Create.route) }
            Self.record("GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Create.route) }
            Self.record("GoogleYouTubeContracts.API.Watermarks.Set.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Watermarks.Set.Create.route) }
            Self.record("GoogleYouTubeContracts.API.Watermarks.Unset.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Watermarks.Unset.Create.route) }
            Self.record("GoogleYouTubeContracts.API.AbuseReports.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.AbuseReports.Create.route) }
            Self.record("GoogleYouTubeContracts.API.Activities.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Activities.List.route) }
            Self.record("GoogleYouTubeContracts.API.Resumable.Captions.Update.Send.route", expected: 1) { Benchmark.consume(GoogleYouTubeContracts.API.Resumable.Captions.Update.Send.route) }
            Self.record("GoogleYouTubeContracts.API.Resumable.Captions.Send.route", expected: 1) { Benchmark.consume(GoogleYouTubeContracts.API.Resumable.Captions.Send.route) }
            Self.record("GoogleYouTubeContracts.API.Resumable.ChannelBanners.Send.route", expected: 1) { Benchmark.consume(GoogleYouTubeContracts.API.Resumable.ChannelBanners.Send.route) }
            Self.record("GoogleYouTubeContracts.API.Resumable.PlaylistImages.Update.Send.route", expected: 1) {
                Benchmark.consume(GoogleYouTubeContracts.API.Resumable.PlaylistImages.Update.Send.route)
            }
            Self.record("GoogleYouTubeContracts.API.Resumable.PlaylistImages.Send.route", expected: 1) { Benchmark.consume(GoogleYouTubeContracts.API.Resumable.PlaylistImages.Send.route) }
            Self.record("GoogleYouTubeContracts.API.Resumable.Thumbnails.Set.Send.route", expected: 1) { Benchmark.consume(GoogleYouTubeContracts.API.Resumable.Thumbnails.Set.Send.route) }
            Self.record("GoogleYouTubeContracts.API.Resumable.Videos.Send.route", expected: 1) { Benchmark.consume(GoogleYouTubeContracts.API.Resumable.Videos.Send.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("GoogleYouTubeContracts.API.Resumable.Watermarks.Set.Send.route", expected: 1) { Benchmark.consume(GoogleYouTubeContracts.API.Resumable.Watermarks.Set.Send.route) }
            Self.record("GoogleYouTubeContracts.API.ChannelSections.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.ChannelSections.List.route) }
            Self.record("GoogleYouTubeContracts.API.ChannelSections.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.ChannelSections.Create.route) }
            Self.record("GoogleYouTubeContracts.API.ChannelSections.Replace.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.ChannelSections.Replace.route) }
            Self.record("GoogleYouTubeContracts.API.ChannelSections.Delete.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.ChannelSections.Delete.route) }
            Self.record("GoogleYouTubeContracts.API.Channels.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Channels.List.route) }
            Self.record("GoogleYouTubeContracts.API.Channels.Replace.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Channels.Replace.route) }
            Self.record("GoogleYouTubeContracts.API.CommentThreads.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.CommentThreads.List.route) }
            Self.record("GoogleYouTubeContracts.API.CommentThreads.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.CommentThreads.Create.route) }
            Self.record("GoogleYouTubeContracts.API.Comments.MarkAsSpam.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Comments.MarkAsSpam.Create.route) }
            Self.record("GoogleYouTubeContracts.API.Comments.SetModerationStatus.Create.route", expected: 3) {
                Benchmark.consume(GoogleYouTubeContracts.API.Comments.SetModerationStatus.Create.route)
            }
            Self.record("GoogleYouTubeContracts.API.Comments.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Comments.List.route) }
            Self.record("GoogleYouTubeContracts.API.Comments.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Comments.Create.route) }
            Self.record("GoogleYouTubeContracts.API.Comments.Replace.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Comments.Replace.route) }
            Self.record("GoogleYouTubeContracts.API.Comments.Delete.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Comments.Delete.route) }
            Self.record("GoogleYouTubeContracts.API.I18nLanguages.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.I18nLanguages.List.route) }
            Self.record("GoogleYouTubeContracts.API.I18nRegions.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.I18nRegions.List.route) }
            Self.record("GoogleYouTubeContracts.API.LiveBroadcasts.Bind.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveBroadcasts.Bind.Create.route) }
            Self.record("GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Create.route) }
            Self.record("GoogleYouTubeContracts.API.LiveBroadcasts.Transition.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveBroadcasts.Transition.Create.route) }
            Self.record("GoogleYouTubeContracts.API.LiveBroadcasts.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveBroadcasts.List.route) }
            Self.record("GoogleYouTubeContracts.API.LiveBroadcasts.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveBroadcasts.Create.route) }
            Self.record("GoogleYouTubeContracts.API.LiveBroadcasts.Replace.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveBroadcasts.Replace.route) }
            Self.record("GoogleYouTubeContracts.API.LiveBroadcasts.Delete.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveBroadcasts.Delete.route) }
            Self.record("GoogleYouTubeContracts.API.LiveChat.Bans.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveChat.Bans.Create.route) }
            Self.record("GoogleYouTubeContracts.API.LiveChat.Bans.Delete.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveChat.Bans.Delete.route) }
            Self.record("GoogleYouTubeContracts.API.LiveChat.Messages.Transition.Create.route", expected: 2) {
                Benchmark.consume(GoogleYouTubeContracts.API.LiveChat.Messages.Transition.Create.route)
            }
            Self.record("GoogleYouTubeContracts.API.LiveChat.Messages.Stream.Get.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveChat.Messages.Stream.Get.route) }
            Self.record("GoogleYouTubeContracts.API.LiveChat.Messages.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveChat.Messages.List.route) }
            Self.record("GoogleYouTubeContracts.API.LiveChat.Messages.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveChat.Messages.Create.route) }
            Self.record("GoogleYouTubeContracts.API.LiveChat.Messages.Delete.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveChat.Messages.Delete.route) }
            Self.record("GoogleYouTubeContracts.API.LiveChat.Moderators.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveChat.Moderators.List.route) }
            Self.record("GoogleYouTubeContracts.API.LiveChat.Moderators.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveChat.Moderators.Create.route) }
            Self.record("GoogleYouTubeContracts.API.LiveChat.Moderators.Delete.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveChat.Moderators.Delete.route) }
            Self.record("GoogleYouTubeContracts.API.LiveStreams.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveStreams.List.route) }
            Self.record("GoogleYouTubeContracts.API.LiveStreams.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveStreams.Create.route) }
            Self.record("GoogleYouTubeContracts.API.LiveStreams.Replace.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveStreams.Replace.route) }
            Self.record("GoogleYouTubeContracts.API.LiveStreams.Delete.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.LiveStreams.Delete.route) }
            Self.record("GoogleYouTubeContracts.API.Members.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Members.List.route) }
            Self.record("GoogleYouTubeContracts.API.MembershipsLevels.List.route", expected: 3) { Benchmark.consume(GoogleYouTubeContracts.API.MembershipsLevels.List.route) }
            Self.record("GoogleYouTubeContracts.API.PlaylistItems.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.PlaylistItems.List.route) }
            Self.record("GoogleYouTubeContracts.API.PlaylistItems.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.PlaylistItems.Create.route) }
            Self.record("GoogleYouTubeContracts.API.PlaylistItems.Replace.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.PlaylistItems.Replace.route) }
            Self.record("GoogleYouTubeContracts.API.PlaylistItems.Delete.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.PlaylistItems.Delete.route) }
            Self.record("GoogleYouTubeContracts.API.Playlists.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Playlists.List.route) }
            Self.record("GoogleYouTubeContracts.API.Playlists.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Playlists.Create.route) }
            Self.record("GoogleYouTubeContracts.API.Playlists.Replace.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Playlists.Replace.route) }
            Self.record("GoogleYouTubeContracts.API.Playlists.Delete.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Playlists.Delete.route) }
            Self.record("GoogleYouTubeContracts.API.Search.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Search.List.route) }
            Self.record("GoogleYouTubeContracts.API.Subscriptions.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Subscriptions.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("GoogleYouTubeContracts.API.Subscriptions.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Subscriptions.Create.route) }
            Self.record("GoogleYouTubeContracts.API.Subscriptions.Delete.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Subscriptions.Delete.route) }
            Self.record("GoogleYouTubeContracts.API.SuperChatEvents.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.SuperChatEvents.List.route) }
            Self.record("GoogleYouTubeContracts.API.Tests.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Tests.Create.route) }
            Self.record("GoogleYouTubeContracts.API.ThirdPartyLinks.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.ThirdPartyLinks.List.route) }
            Self.record("GoogleYouTubeContracts.API.ThirdPartyLinks.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.ThirdPartyLinks.Create.route) }
            Self.record("GoogleYouTubeContracts.API.ThirdPartyLinks.Replace.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.ThirdPartyLinks.Replace.route) }
            Self.record("GoogleYouTubeContracts.API.ThirdPartyLinks.Delete.route", expected: 4) { Benchmark.consume(GoogleYouTubeContracts.API.ThirdPartyLinks.Delete.route) }
            Self.record("GoogleYouTubeContracts.API.Thumbnails.Set.Upload.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Thumbnails.Set.Upload.Create.route) }
            Self.record("GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Create.route) }
            Self.record("GoogleYouTubeContracts.API.Thumbnails.Set.Create.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.Thumbnails.Set.Create.route) }
            Self.record("GoogleYouTubeContracts.API.VideoAbuseReportReasons.List.route", expected: 3) { Benchmark.consume(GoogleYouTubeContracts.API.VideoAbuseReportReasons.List.route) }
            Self.record("GoogleYouTubeContracts.API.VideoCategories.List.route", expected: 2) { Benchmark.consume(GoogleYouTubeContracts.API.VideoCategories.List.route) }
            Self.record("GoogleYouTubeContracts.API.VideoTrainability.Get.route", expected: 3) { Benchmark.consume(GoogleYouTubeContracts.API.VideoTrainability.Get.route) }
        }
    }
#endif
