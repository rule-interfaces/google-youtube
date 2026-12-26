public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct AbuseReports: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var abuseReports: Google.YouTube.Path.AbuseReports { .init(contract: contract) }
}

extension Google.YouTube.Path.AbuseReports {
    public func create(
        _ query: GoogleYouTubeContracts.API.AbuseReports.Request.CreateQuery,
        _ request: GoogleYouTubeContracts.API.AbuseReports.Request.Create
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.AbuseReport {
        try await self.contract.abuseReports.create(query, request)
    }
}
