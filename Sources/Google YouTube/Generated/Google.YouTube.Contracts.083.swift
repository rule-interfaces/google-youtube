public import Google_YouTube_Types
public import JSON

extension Google.YouTube.Path {
    public struct Videos: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var videos: Google.YouTube.Path.Videos { .init(contract: contract) }
}

extension Google.YouTube.Path.Videos {
    public func batchGetStats(
        id: [String]? = nil,
        onBehalfOfContentOwner: String? = nil,
        part: [String]? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.BatchGetStatsResponse {
        try await self.contract.videos.batchGetStats(GoogleYouTubeContracts.API.Videos.Request.BatchGetStatsQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner, part: part, fields: fields))
    }

    public func list(
        part: [String],
        chart: GoogleYouTubeContracts.API.Videos.Request.ListQuery.Chart? = nil,
        hl: String? = nil,
        id: [String]? = nil,
        locale: String? = nil,
        maxHeight: Int32? = nil,
        maxResults: UInt32? = nil,
        maxWidth: Int32? = nil,
        myRating: GoogleYouTubeContracts.API.Videos.Request.ListQuery.MyRating? = nil,
        onBehalfOfContentOwner: String? = nil,
        pageToken: String? = nil,
        regionCode: String? = nil,
        videoCategoryId: String? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoListResponse {
        try await self.contract.videos.list(
            GoogleYouTubeContracts.API.Videos.Request.ListQuery(
                part: part,
                chart: chart,
                hl: hl,
                id: id,
                locale: locale,
                maxHeight: maxHeight,
                maxResults: maxResults,
                maxWidth: maxWidth,
                myRating: myRating,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                pageToken: pageToken,
                regionCode: regionCode,
                videoCategoryId: videoCategoryId,
                fields: fields
            )
        )
    }

    public func create(
        part: [String],
        autoLevels: Bool? = nil,
        notifySubscribers: Bool? = nil,
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        stabilize: Bool? = nil,
        fields: String? = nil,
        ageGating: Google.YouTube.VideoAgeGating? = nil,
        brandPartner: Google.YouTube.BrandPartner? = nil,
        contentDetails: Google.YouTube.VideoContentDetails? = nil,
        etag: String? = nil,
        fileDetails: Google.YouTube.VideoFileDetails? = nil,
        id: String? = nil,
        kind: String? = nil,
        liveStreamingDetails: Google.YouTube.VideoLiveStreamingDetails? = nil,
        localizations: [String: Google.YouTube.VideoLocalization]? = nil,
        monetizationDetails: Google.YouTube.VideoMonetizationDetails? = nil,
        paidProductPlacementDetails: Google.YouTube.VideoPaidProductPlacementDetails? = nil,
        player: Google.YouTube.VideoPlayer? = nil,
        processingDetails: Google.YouTube.VideoProcessingDetails? = nil,
        projectDetails: JSON? = nil,
        recordingDetails: Google.YouTube.VideoRecordingDetails? = nil,
        snippet: Google.YouTube.VideoSnippet? = nil,
        statistics: Google.YouTube.VideoStatistics? = nil,
        status: Google.YouTube.VideoStatus? = nil,
        suggestions: Google.YouTube.VideoSuggestions? = nil,
        topicDetails: Google.YouTube.VideoTopicDetails? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Video {
        try await self.contract.videos.create(
            GoogleYouTubeContracts.API.Videos.Request.CreateQuery(
                part: part,
                autoLevels: autoLevels,
                notifySubscribers: notifySubscribers,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                stabilize: stabilize,
                fields: fields
            ),
            GoogleYouTubeContracts.API.Videos.Request.Create(
                ageGating: ageGating,
                brandPartner: brandPartner,
                contentDetails: contentDetails,
                etag: etag,
                fileDetails: fileDetails,
                id: id,
                kind: kind,
                liveStreamingDetails: liveStreamingDetails,
                localizations: localizations,
                monetizationDetails: monetizationDetails,
                paidProductPlacementDetails: paidProductPlacementDetails,
                player: player,
                processingDetails: processingDetails,
                projectDetails: projectDetails,
                recordingDetails: recordingDetails,
                snippet: snippet,
                statistics: statistics,
                status: status,
                suggestions: suggestions,
                topicDetails: topicDetails
            )
        )
    }

    public func replace(
        part: [String],
        onBehalfOfContentOwner: String? = nil,
        fields: String? = nil,
        ageGating: Google.YouTube.VideoAgeGating? = nil,
        brandPartner: Google.YouTube.BrandPartner? = nil,
        contentDetails: Google.YouTube.VideoContentDetails? = nil,
        etag: String? = nil,
        fileDetails: Google.YouTube.VideoFileDetails? = nil,
        id: String? = nil,
        kind: String? = nil,
        liveStreamingDetails: Google.YouTube.VideoLiveStreamingDetails? = nil,
        localizations: [String: Google.YouTube.VideoLocalization]? = nil,
        monetizationDetails: Google.YouTube.VideoMonetizationDetails? = nil,
        paidProductPlacementDetails: Google.YouTube.VideoPaidProductPlacementDetails? = nil,
        player: Google.YouTube.VideoPlayer? = nil,
        processingDetails: Google.YouTube.VideoProcessingDetails? = nil,
        projectDetails: JSON? = nil,
        recordingDetails: Google.YouTube.VideoRecordingDetails? = nil,
        snippet: Google.YouTube.VideoSnippet? = nil,
        statistics: Google.YouTube.VideoStatistics? = nil,
        status: Google.YouTube.VideoStatus? = nil,
        suggestions: Google.YouTube.VideoSuggestions? = nil,
        topicDetails: Google.YouTube.VideoTopicDetails? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Video {
        try await self.contract.videos.replace(
            GoogleYouTubeContracts.API.Videos.Request.ReplaceQuery(part: part, onBehalfOfContentOwner: onBehalfOfContentOwner, fields: fields),
            GoogleYouTubeContracts.API.Videos.Request.Replace(
                ageGating: ageGating,
                brandPartner: brandPartner,
                contentDetails: contentDetails,
                etag: etag,
                fileDetails: fileDetails,
                id: id,
                kind: kind,
                liveStreamingDetails: liveStreamingDetails,
                localizations: localizations,
                monetizationDetails: monetizationDetails,
                paidProductPlacementDetails: paidProductPlacementDetails,
                player: player,
                processingDetails: processingDetails,
                projectDetails: projectDetails,
                recordingDetails: recordingDetails,
                snippet: snippet,
                statistics: statistics,
                status: status,
                suggestions: suggestions,
                topicDetails: topicDetails
            )
        )
    }

    public func delete(id: String, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) {
        try await self.contract.videos.delete(GoogleYouTubeContracts.API.Videos.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner))
    }
}
