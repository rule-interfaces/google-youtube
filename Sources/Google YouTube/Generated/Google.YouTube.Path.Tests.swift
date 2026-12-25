extension Google.YouTube.Path {
    public struct Tests: Sendable {
        let contract: Google.YouTube.API
        public func create(_ query: Google.YouTube.API.Tests.Request.CreateQuery, _ request: Google.YouTube.API.Tests.Request.Create) async throws(Google.YouTube.Failure) -> Google.YouTube.TestItem {
            try await self.contract.tests.create(query, request)
        }
    }
}
