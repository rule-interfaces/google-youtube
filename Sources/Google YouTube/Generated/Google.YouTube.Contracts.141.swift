public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct VideoTrainability: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var videoTrainability: Google.YouTube.Path.VideoTrainability { .init(contract: contract) }
}

extension Google.YouTube.Path.VideoTrainability {
    public func get(id: String? = nil, fields: String? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoTrainability {
        try await self.contract.videoTrainability.get(GoogleYouTubeContracts.API.VideoTrainability.Request.GetQuery(id: id, fields: fields))
    }
}
