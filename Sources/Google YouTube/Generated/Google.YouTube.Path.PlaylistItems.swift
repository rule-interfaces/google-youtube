extension Google.YouTube.Path {
    public struct PlaylistItems: Sendable {
        let contract: Google.YouTube.API
        public func get(
            part: [String],
            onBehalfOfContentOwner: String? = nil,
            playlistId: String? = nil,
            videoId: String? = nil,
            pageToken: String? = nil,
            id: [String]? = nil,
            maxResults: Int64? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistItemListResponse {
            try await self.contract.playlistItems.get(
                Google.YouTube.API.PlaylistItems.Request.GetQuery(
                    part: part,
                    onBehalfOfContentOwner: onBehalfOfContentOwner,
                    playlistId: playlistId,
                    videoId: videoId,
                    pageToken: pageToken,
                    id: id,
                    maxResults: maxResults
                )
            )
        }
        public func create(
            _ query: Google.YouTube.API.PlaylistItems.Request.CreateQuery,
            _ request: Google.YouTube.API.PlaylistItems.Request.Create
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistItem { try await self.contract.playlistItems.create(query, request) }
        public func replace(
            _ query: Google.YouTube.API.PlaylistItems.Request.ReplaceQuery,
            _ request: Google.YouTube.API.PlaylistItems.Request.Replace
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistItem { try await self.contract.playlistItems.replace(query, request) }
        public func delete(id: String, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) {
            try await self.contract.playlistItems.delete(Google.YouTube.API.PlaylistItems.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner))
        }
    }
}
