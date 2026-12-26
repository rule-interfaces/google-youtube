public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct LiveBroadcasts: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var liveBroadcasts: Google.YouTube.Path.LiveBroadcasts { .init(contract: contract) }
}

extension Google.YouTube.Path.LiveBroadcasts {
    public func list(
        part: [String],
        broadcastStatus: GoogleYouTubeContracts.API.LiveBroadcasts.Request.ListQuery.BroadcastStatus? = nil,
        broadcastType: GoogleYouTubeContracts.API.LiveBroadcasts.Request.ListQuery.BroadcastType? = nil,
        id: [String]? = nil,
        maxResults: UInt32? = nil,
        mine: Bool? = nil,
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        pageToken: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcastListResponse {
        try await self.contract.liveBroadcasts.list(
            GoogleYouTubeContracts.API.LiveBroadcasts.Request.ListQuery(
                part: part,
                broadcastStatus: broadcastStatus,
                broadcastType: broadcastType,
                id: id,
                maxResults: maxResults,
                mine: mine,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                pageToken: pageToken
            )
        )
    }

    public func create(
        _ query: GoogleYouTubeContracts.API.LiveBroadcasts.Request.CreateQuery,
        _ request: GoogleYouTubeContracts.API.LiveBroadcasts.Request.Create
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcast {
        try await self.contract.liveBroadcasts.create(query, request)
    }

    public func replace(
        _ query: GoogleYouTubeContracts.API.LiveBroadcasts.Request.ReplaceQuery,
        _ request: GoogleYouTubeContracts.API.LiveBroadcasts.Request.Replace
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcast {
        try await self.contract.liveBroadcasts.replace(query, request)
    }

    public func delete(id: String, onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil) async throws(Google.YouTube.Failure) {
        try await self.contract.liveBroadcasts.delete(
            GoogleYouTubeContracts.API.LiveBroadcasts.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner, onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel)
        )
    }
}
