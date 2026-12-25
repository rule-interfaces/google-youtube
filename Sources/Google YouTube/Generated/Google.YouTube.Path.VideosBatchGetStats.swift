extension Google.YouTube.Path {
    public struct VideosBatchGetStats: Sendable {
        let contract: Google.YouTube.API
        public func get(id: [String]? = nil, onBehalfOfContentOwner: String? = nil, part: [String]? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.BatchGetStatsResponse {
            try await self.contract.videosBatchGetStats.get(Google.YouTube.API.VideosBatchGetStats.Request.GetQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner, part: part))
        }
    }
}
