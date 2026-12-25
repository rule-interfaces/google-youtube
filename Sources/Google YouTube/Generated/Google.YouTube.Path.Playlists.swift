extension Google.YouTube.Path {
    public struct Playlists: Sendable {
        let contract: Google.YouTube.API
        public func get(
            part: [String],
            onBehalfOfContentOwner: String? = nil,
            id: [String]? = nil,
            channelId: String? = nil,
            pageToken: String? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            maxResults: Int64? = nil,
            mine: Bool? = nil,
            hl: String? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistListResponse {
            try await self.contract.playlists.get(
                Google.YouTube.API.Playlists.Request.GetQuery(
                    part: part,
                    onBehalfOfContentOwner: onBehalfOfContentOwner,
                    id: id,
                    channelId: channelId,
                    pageToken: pageToken,
                    onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                    maxResults: maxResults,
                    mine: mine,
                    hl: hl
                )
            )
        }
        public func create(
            _ query: Google.YouTube.API.Playlists.Request.CreateQuery,
            _ request: Google.YouTube.API.Playlists.Request.Create
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.Playlist { try await self.contract.playlists.create(query, request) }
        public func replace(
            _ query: Google.YouTube.API.Playlists.Request.ReplaceQuery,
            _ request: Google.YouTube.API.Playlists.Request.Replace
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.Playlist { try await self.contract.playlists.replace(query, request) }
        public func delete(id: String, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) {
            try await self.contract.playlists.delete(Google.YouTube.API.Playlists.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner))
        }
    }
}
