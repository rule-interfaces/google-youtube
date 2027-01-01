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
        videoId: String? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistItemListResponse {
        try await self.contract.playlistItems.list(
            GoogleYouTubeContracts.API.PlaylistItems.Request.ListQuery(
                part: part,
                id: id,
                maxResults: maxResults,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                pageToken: pageToken,
                playlistId: playlistId,
                videoId: videoId,
                fields: fields
            )
        )
    }

    public func create(
        part: [String],
        onBehalfOfContentOwner: String? = nil,
        fields: String? = nil,
        contentDetails: Google.YouTube.PlaylistItemContentDetails? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.PlaylistItemSnippet? = nil,
        status: Google.YouTube.PlaylistItemStatus? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistItem {
        try await self.contract.playlistItems.create(
            GoogleYouTubeContracts.API.PlaylistItems.Request.CreateQuery(part: part, onBehalfOfContentOwner: onBehalfOfContentOwner, fields: fields),
            GoogleYouTubeContracts.API.PlaylistItems.Request.Create(contentDetails: contentDetails, etag: etag, id: id, kind: kind, snippet: snippet, status: status)
        )
    }

    public func replace(
        part: [String],
        onBehalfOfContentOwner: String? = nil,
        fields: String? = nil,
        contentDetails: Google.YouTube.PlaylistItemContentDetails? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.PlaylistItemSnippet? = nil,
        status: Google.YouTube.PlaylistItemStatus? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistItem {
        try await self.contract.playlistItems.replace(
            GoogleYouTubeContracts.API.PlaylistItems.Request.ReplaceQuery(part: part, onBehalfOfContentOwner: onBehalfOfContentOwner, fields: fields),
            GoogleYouTubeContracts.API.PlaylistItems.Request.Replace(contentDetails: contentDetails, etag: etag, id: id, kind: kind, snippet: snippet, status: status)
        )
    }

    public func delete(id: String, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) {
        try await self.contract.playlistItems.delete(GoogleYouTubeContracts.API.PlaylistItems.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner))
    }
}
