public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct LiveStreams: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var liveStreams: Google.YouTube.Path.LiveStreams { .init(contract: contract) }
}

extension Google.YouTube.Path.LiveStreams {
    public func list(
        part: [String],
        id: [String]? = nil,
        maxResults: UInt32? = nil,
        mine: Bool? = nil,
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        pageToken: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveStreamListResponse {
        try await self.contract.liveStreams.list(
            GoogleYouTubeContracts.API.LiveStreams.Request.ListQuery(
                part: part,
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
        _ query: GoogleYouTubeContracts.API.LiveStreams.Request.CreateQuery,
        _ request: GoogleYouTubeContracts.API.LiveStreams.Request.Create
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveStream {
        try await self.contract.liveStreams.create(query, request)
    }

    public func replace(
        _ query: GoogleYouTubeContracts.API.LiveStreams.Request.ReplaceQuery,
        _ request: GoogleYouTubeContracts.API.LiveStreams.Request.Replace
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveStream {
        try await self.contract.liveStreams.replace(query, request)
    }

    public func delete(id: String, onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil) async throws(Google.YouTube.Failure) {
        try await self.contract.liveStreams.delete(
            GoogleYouTubeContracts.API.LiveStreams.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner, onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel)
        )
    }
}
