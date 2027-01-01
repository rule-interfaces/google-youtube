public import Google_YouTube_Types

extension Google.YouTube.Path.Videos {
    public struct ReportAbuse: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Videos {
    public var reportAbuse: Google.YouTube.Path.Videos.ReportAbuse { .init(contract: contract) }
}

extension Google.YouTube.Path.Videos.ReportAbuse {
    public func create(
        reasonId: String,
        videoId: String,
        onBehalfOfContentOwner: String? = nil,
        comments: String? = nil,
        language: String? = nil,
        secondaryReasonId: String? = nil
    ) async throws(Google.YouTube.Failure) {
        try await self.contract.videos.reportAbuse.create(
            GoogleYouTubeContracts.API.Videos.ReportAbuse.Request.CreateQuery(onBehalfOfContentOwner: onBehalfOfContentOwner),
            GoogleYouTubeContracts.API.Videos.ReportAbuse.Request.Create(reasonId: reasonId, videoId: videoId, comments: comments, language: language, secondaryReasonId: secondaryReasonId)
        )
    }
}
