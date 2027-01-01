public import Google_YouTube_Types

extension Google.YouTube.Path.LiveBroadcasts {
    public struct Transition: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.LiveBroadcasts {
    public var transition: Google.YouTube.Path.LiveBroadcasts.Transition { .init(contract: contract) }
}

extension Google.YouTube.Path.LiveBroadcasts.Transition {
    public func create(
        broadcastStatus: GoogleYouTubeContracts.API.LiveBroadcasts.Transition.Request.CreateQuery.BroadcastStatus,
        id: String,
        part: [String],
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcast {
        try await self.contract.liveBroadcasts.transition.create(
            GoogleYouTubeContracts.API.LiveBroadcasts.Transition.Request.CreateQuery(
                broadcastStatus: broadcastStatus,
                id: id,
                part: part,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                fields: fields
            )
        )
    }
}
