public import Google_YouTube_Types

extension Google.YouTube.Path.Videos {
    public struct GetRating: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Videos {
    public var getRating: Google.YouTube.Path.Videos.GetRating { .init(contract: contract) }
}

extension Google.YouTube.Path.Videos.GetRating {
    public func get(id: [String], onBehalfOfContentOwner: String? = nil, fields: String? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoGetRatingResponse {
        try await self.contract.videos.getRating.get(GoogleYouTubeContracts.API.Videos.GetRating.Request.GetQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner, fields: fields))
    }
}
