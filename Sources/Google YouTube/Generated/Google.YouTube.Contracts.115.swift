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
        pageToken: String? = nil,
        fields: String? = nil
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
                pageToken: pageToken,
                fields: fields
            )
        )
    }

    public func create(
        part: [String],
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        fields: String? = nil,
        contentDetails: Google.YouTube.LiveBroadcastContentDetails? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        monetizationDetails: Google.YouTube.LiveBroadcastMonetizationDetails? = nil,
        snippet: Google.YouTube.LiveBroadcastSnippet? = nil,
        statistics: Google.YouTube.LiveBroadcastStatistics? = nil,
        status: Google.YouTube.LiveBroadcastStatus? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcast {
        try await self.contract.liveBroadcasts.create(
            GoogleYouTubeContracts.API.LiveBroadcasts.Request.CreateQuery(
                part: part,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                fields: fields
            ),
            GoogleYouTubeContracts.API.LiveBroadcasts.Request.Create(
                contentDetails: contentDetails,
                etag: etag,
                id: id,
                kind: kind,
                monetizationDetails: monetizationDetails,
                snippet: snippet,
                statistics: statistics,
                status: status
            )
        )
    }

    public func replace(
        part: [String],
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        fields: String? = nil,
        contentDetails: Google.YouTube.LiveBroadcastContentDetails? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        monetizationDetails: Google.YouTube.LiveBroadcastMonetizationDetails? = nil,
        snippet: Google.YouTube.LiveBroadcastSnippet? = nil,
        statistics: Google.YouTube.LiveBroadcastStatistics? = nil,
        status: Google.YouTube.LiveBroadcastStatus? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcast {
        try await self.contract.liveBroadcasts.replace(
            GoogleYouTubeContracts.API.LiveBroadcasts.Request.ReplaceQuery(
                part: part,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                fields: fields
            ),
            GoogleYouTubeContracts.API.LiveBroadcasts.Request.Replace(
                contentDetails: contentDetails,
                etag: etag,
                id: id,
                kind: kind,
                monetizationDetails: monetizationDetails,
                snippet: snippet,
                statistics: statistics,
                status: status
            )
        )
    }

    public func delete(id: String, onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil) async throws(Google.YouTube.Failure) {
        try await self.contract.liveBroadcasts.delete(
            GoogleYouTubeContracts.API.LiveBroadcasts.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner, onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel)
        )
    }
}
