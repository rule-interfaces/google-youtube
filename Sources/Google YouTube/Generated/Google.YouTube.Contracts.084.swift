public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct PlaylistImages: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var playlistImages: Google.YouTube.Path.PlaylistImages { .init(contract: contract) }
}

extension Google.YouTube.Path.PlaylistImages {
    public func list(
        maxResults: UInt32? = nil,
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        pageToken: String? = nil,
        parent: String? = nil,
        part: [String]? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImageListResponse {
        try await self.contract.playlistImages.list(
            GoogleYouTubeContracts.API.PlaylistImages.Request.ListQuery(
                maxResults: maxResults,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                pageToken: pageToken,
                parent: parent,
                part: part
            )
        )
    }

    public func create(
        _ query: GoogleYouTubeContracts.API.PlaylistImages.Request.CreateQuery,
        _ request: GoogleYouTubeContracts.API.PlaylistImages.Request.Create
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage {
        try await self.contract.playlistImages.create(query, request)
    }

    public func replace(
        _ query: GoogleYouTubeContracts.API.PlaylistImages.Request.ReplaceQuery,
        _ request: GoogleYouTubeContracts.API.PlaylistImages.Request.Replace
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage {
        try await self.contract.playlistImages.replace(query, request)
    }

    public func delete(id: String? = nil, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) {
        try await self.contract.playlistImages.delete(GoogleYouTubeContracts.API.PlaylistImages.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner))
    }
}
