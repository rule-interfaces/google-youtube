public import Google_YouTube_Types

extension Google.YouTube.Path.LiveBroadcasts {
    public struct Bind: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.LiveBroadcasts {
    public var bind: Google.YouTube.Path.LiveBroadcasts.Bind { .init(contract: contract) }
}

extension Google.YouTube.Path.LiveBroadcasts.Bind {
    public func create(
        id: String,
        part: [String],
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        streamId: String? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcast {
        try await self.contract.liveBroadcasts.bind.create(
            GoogleYouTubeContracts.API.LiveBroadcasts.Bind.Request.CreateQuery(
                id: id,
                part: part,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                streamId: streamId,
                fields: fields
            )
        )
    }
}
