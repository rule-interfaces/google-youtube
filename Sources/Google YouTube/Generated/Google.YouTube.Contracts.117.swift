public import Google_YouTube_Types

extension Google.YouTube.Path.LiveBroadcasts {
    public struct Cuepoint: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.LiveBroadcasts {
    public var cuepoint: Google.YouTube.Path.LiveBroadcasts.Cuepoint { .init(contract: contract) }
}

extension Google.YouTube.Path.LiveBroadcasts.Cuepoint {
    public func create(
        _ query: GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Request.CreateQuery,
        _ request: GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Request.Create
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Cuepoint {
        try await self.contract.liveBroadcasts.cuepoint.create(query, request)
    }
}
