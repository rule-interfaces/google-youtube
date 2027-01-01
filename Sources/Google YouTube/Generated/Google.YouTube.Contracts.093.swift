public import Google_YouTube_Types

extension Google.YouTube.Path.Watermarks {
    public struct Unset: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Watermarks {
    public var unset: Google.YouTube.Path.Watermarks.Unset { .init(contract: contract) }
}

extension Google.YouTube.Path.Watermarks.Unset {
    public func create(channelId: String, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) {
        try await self.contract.watermarks.unset.create(GoogleYouTubeContracts.API.Watermarks.Unset.Request.CreateQuery(channelId: channelId, onBehalfOfContentOwner: onBehalfOfContentOwner))
    }
}
