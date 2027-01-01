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
        part: [String]? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImageListResponse {
        try await self.contract.playlistImages.list(
            GoogleYouTubeContracts.API.PlaylistImages.Request.ListQuery(
                maxResults: maxResults,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                pageToken: pageToken,
                parent: parent,
                part: part,
                fields: fields
            )
        )
    }

    public func create(
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        part: [String]? = nil,
        fields: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.PlaylistImageSnippet? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage {
        try await self.contract.playlistImages.create(
            GoogleYouTubeContracts.API.PlaylistImages.Request.CreateQuery(
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                part: part,
                fields: fields
            ),
            GoogleYouTubeContracts.API.PlaylistImages.Request.Create(id: id, kind: kind, snippet: snippet)
        )
    }

    public func replace(
        onBehalfOfContentOwner: String? = nil,
        part: [String]? = nil,
        fields: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.PlaylistImageSnippet? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage {
        try await self.contract.playlistImages.replace(
            GoogleYouTubeContracts.API.PlaylistImages.Request.ReplaceQuery(onBehalfOfContentOwner: onBehalfOfContentOwner, part: part, fields: fields),
            GoogleYouTubeContracts.API.PlaylistImages.Request.Replace(id: id, kind: kind, snippet: snippet)
        )
    }

    public func delete(id: String? = nil, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) {
        try await self.contract.playlistImages.delete(GoogleYouTubeContracts.API.PlaylistImages.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner))
    }
}
