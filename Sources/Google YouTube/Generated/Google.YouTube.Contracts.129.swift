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
        pageToken: String? = nil,
        fields: String? = nil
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
        contentDetails: Google.YouTube.PlaylistContentDetails? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        localizations: [String: Google.YouTube.PlaylistLocalization]? = nil,
        player: Google.YouTube.PlaylistPlayer? = nil,
        snippet: Google.YouTube.PlaylistSnippet? = nil,
        status: Google.YouTube.PlaylistStatus? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Playlist {
        try await self.contract.playlists.create(
            GoogleYouTubeContracts.API.Playlists.Request.CreateQuery(
                part: part,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                fields: fields
            ),
            GoogleYouTubeContracts.API.Playlists.Request.Create(
                contentDetails: contentDetails,
                etag: etag,
                id: id,
                kind: kind,
                localizations: localizations,
                player: player,
                snippet: snippet,
                status: status
            )
        )
    }

    public func replace(
        part: [String],
        onBehalfOfContentOwner: String? = nil,
        fields: String? = nil,
        contentDetails: Google.YouTube.PlaylistContentDetails? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        localizations: [String: Google.YouTube.PlaylistLocalization]? = nil,
        player: Google.YouTube.PlaylistPlayer? = nil,
        snippet: Google.YouTube.PlaylistSnippet? = nil,
        status: Google.YouTube.PlaylistStatus? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Playlist {
        try await self.contract.playlists.replace(
            GoogleYouTubeContracts.API.Playlists.Request.ReplaceQuery(part: part, onBehalfOfContentOwner: onBehalfOfContentOwner, fields: fields),
            GoogleYouTubeContracts.API.Playlists.Request.Replace(
                contentDetails: contentDetails,
                etag: etag,
                id: id,
                kind: kind,
                localizations: localizations,
                player: player,
                snippet: snippet,
                status: status
            )
        )
    }

    public func delete(id: String, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) {
        try await self.contract.playlists.delete(GoogleYouTubeContracts.API.Playlists.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner))
    }
}
