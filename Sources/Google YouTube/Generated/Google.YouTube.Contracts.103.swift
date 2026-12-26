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
        _ query: GoogleYouTubeContracts.API.Videos.ReportAbuse.Request.CreateQuery,
        _ request: GoogleYouTubeContracts.API.Videos.ReportAbuse.Request.Create
    ) async throws(Google.YouTube.Failure) {
        try await self.contract.videos.reportAbuse.create(query, request)
    }
}
