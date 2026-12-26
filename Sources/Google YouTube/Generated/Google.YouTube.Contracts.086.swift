public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct PlaylistItems: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var playlistItems: Google.YouTube.Path.PlaylistItems { .init(contract: contract) }
}

extension Google.YouTube.Path.PlaylistItems {
    public func list(
        part: [String],
        id: [String]? = nil,
        maxResults: UInt32? = nil,
        onBehalfOfContentOwner: String? = nil,
        pageToken: String? = nil,
        playlistId: String? = nil,
        videoId: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistItemListResponse {
        try await self.contract.playlistItems.list(
            GoogleYouTubeContracts.API.PlaylistItems.Request.ListQuery(
                part: part,
                id: id,
                maxResults: maxResults,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                pageToken: pageToken,
                playlistId: playlistId,
                videoId: videoId
            )
        )
    }

    public func create(
        _ query: GoogleYouTubeContracts.API.PlaylistItems.Request.CreateQuery,
        _ request: GoogleYouTubeContracts.API.PlaylistItems.Request.Create
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistItem {
        try await self.contract.playlistItems.create(query, request)
    }

    public func replace(
        _ query: GoogleYouTubeContracts.API.PlaylistItems.Request.ReplaceQuery,
        _ request: GoogleYouTubeContracts.API.PlaylistItems.Request.Replace
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistItem {
        try await self.contract.playlistItems.replace(query, request)
    }

    public func delete(id: String, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) {
        try await self.contract.playlistItems.delete(GoogleYouTubeContracts.API.PlaylistItems.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner))
    }
}
