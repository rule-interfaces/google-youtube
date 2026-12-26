public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct Playlists: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var playlists: Google.YouTube.Path.Playlists { .init(contract: contract) }
}

extension Google.YouTube.Path.Playlists {
    public func list(
        part: [String],
        channelId: String? = nil,
        hl: String? = nil,
        id: [String]? = nil,
        maxResults: UInt32? = nil,
        mine: Bool? = nil,
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        pageToken: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistListResponse {
        try await self.contract.playlists.list(
            GoogleYouTubeContracts.API.Playlists.Request.ListQuery(
                part: part,
                channelId: channelId,
                hl: hl,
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
        _ query: GoogleYouTubeContracts.API.Playlists.Request.CreateQuery,
        _ request: GoogleYouTubeContracts.API.Playlists.Request.Create
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Playlist {
        try await self.contract.playlists.create(query, request)
    }

    public func replace(
        _ query: GoogleYouTubeContracts.API.Playlists.Request.ReplaceQuery,
        _ request: GoogleYouTubeContracts.API.Playlists.Request.Replace
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Playlist {
        try await self.contract.playlists.replace(query, request)
    }

    public func delete(id: String, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) {
        try await self.contract.playlists.delete(GoogleYouTubeContracts.API.Playlists.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner))
    }
}
