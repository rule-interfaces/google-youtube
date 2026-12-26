public import Google_YouTube_Types

extension Google.YouTube.Path.Videos {
    public struct Rate: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Videos {
    public var rate: Google.YouTube.Path.Videos.Rate { .init(contract: contract) }
}

extension Google.YouTube.Path.Videos.Rate {
    public func create(id: String, rating: GoogleYouTubeContracts.API.Videos.Rate.Request.CreateQuery.Rating) async throws(Google.YouTube.Failure) {
        try await self.contract.videos.rate.create(GoogleYouTubeContracts.API.Videos.Rate.Request.CreateQuery(id: id, rating: rating))
    }
}
