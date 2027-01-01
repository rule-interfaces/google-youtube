public import Google_YouTube_Types
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Google.YouTube.Path.Videos {
    public struct Resumable: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Videos {
    public var resumable: Google.YouTube.Path.Videos.Resumable { .init(contract: contract) }
}

extension Google.YouTube.Path.Videos.Resumable {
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
        topicDetails: Google.YouTube.VideoTopicDetails? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.YouTube.Failure) {
        _ = try await self.contract.videos.resumable.create(
            GoogleYouTubeContracts.API.Videos.Resumable.Request.CreateQuery(
                part: part,
                autoLevels: autoLevels,
                notifySubscribers: notifySubscribers,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                stabilize: stabilize,
                fields: fields
            ),
            GoogleYouTubeContracts.API.Videos.Resumable.Request.CreateHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleYouTubeContracts.API.Videos.Resumable.Request.Create(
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

    public func createReply(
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
        topicDetails: Google.YouTube.VideoTopicDetails? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.YouTube.Failure) -> HTTP.Reply.Message<GoogleYouTubeContracts.API.Videos.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.videos.resumable.create(
            GoogleYouTubeContracts.API.Videos.Resumable.Request.CreateQuery(
                part: part,
                autoLevels: autoLevels,
                notifySubscribers: notifySubscribers,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                stabilize: stabilize,
                fields: fields
            ),
            GoogleYouTubeContracts.API.Videos.Resumable.Request.CreateHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleYouTubeContracts.API.Videos.Resumable.Request.Create(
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
}
