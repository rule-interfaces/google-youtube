public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct Tests: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var tests: Google.YouTube.Path.Tests { .init(contract: contract) }
}

extension Google.YouTube.Path.Tests {
    public func create(
        _ query: GoogleYouTubeContracts.API.Tests.Request.CreateQuery,
        _ request: GoogleYouTubeContracts.API.Tests.Request.Create
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.TestItem {
        try await self.contract.tests.create(query, request)
    }
}
