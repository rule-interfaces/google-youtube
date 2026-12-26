public import Google_YouTube_Types

extension Google.YouTube.Path.Watermarks {
    public struct Set: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Watermarks {
    public var set: Google.YouTube.Path.Watermarks.Set { .init(contract: contract) }
}

extension Google.YouTube.Path.Watermarks.Set {
    public func create(
        _ query: GoogleYouTubeContracts.API.Watermarks.Set.Request.CreateQuery,
        _ request: GoogleYouTubeContracts.API.Watermarks.Set.Request.Create
    ) async throws(Google.YouTube.Failure) {
        try await self.contract.watermarks.set.create(query, request)
    }
}
