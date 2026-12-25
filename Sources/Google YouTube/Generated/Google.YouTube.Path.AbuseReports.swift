extension Google.YouTube.Path {
    public struct AbuseReports: Sendable {
        let contract: Google.YouTube.API
        public func create(
            _ query: Google.YouTube.API.AbuseReports.Request.CreateQuery,
            _ request: Google.YouTube.API.AbuseReports.Request.Create
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.AbuseReport { try await self.contract.abuseReports.create(query, request) }
    }
}
