public import Google_YouTube_Types

extension Google.YouTube.Path.Thumbnails {
    public struct Set: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Thumbnails {
    public var set: Google.YouTube.Path.Thumbnails.Set { .init(contract: contract) }
}

extension Google.YouTube.Path.Thumbnails.Set {
    public func create(videoId: String, onBehalfOfContentOwner: String? = nil, fields: String? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.ThumbnailSetResponse {
        try await self.contract.thumbnails.set.create(GoogleYouTubeContracts.API.Thumbnails.Set.Request.CreateQuery(videoId: videoId, onBehalfOfContentOwner: onBehalfOfContentOwner, fields: fields))
    }
}
