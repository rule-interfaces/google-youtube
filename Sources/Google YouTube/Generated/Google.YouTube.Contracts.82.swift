extension Google.YouTube.Path {
    public struct VideoTrainability: Sendable {
        let contract: Google.YouTube.API
        public func get(id: String? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoTrainability {
            try await self.contract.videoTrainability.get(Google.YouTube.API.VideoTrainability.Request.GetQuery(id: id))
        }
    }
}
