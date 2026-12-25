extension Google.YouTube.Path {
    public struct Playlists: Sendable {
        let contract: Google.YouTube.API
        public func get(
            part: [String],
            channelId: String? = nil,
            hl: String? = nil,
            id: [String]? = nil,
            maxResults: Int64? = nil,
            mine: Bool? = nil,
            onBehalfOfContentOwner: String? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            pageToken: String? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistListResponse {
            try await self.contract.playlists.get(
                Google.YouTube.API.Playlists.Request.GetQuery(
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
