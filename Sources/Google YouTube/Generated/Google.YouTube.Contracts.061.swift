public import Google_YouTube_Types

extension Google.YouTube.Path.ChannelBanners {
    public struct Insert: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.ChannelBanners {
    public var insert: Google.YouTube.Path.ChannelBanners.Insert { .init(contract: contract) }
}

extension Google.YouTube.Path.ChannelBanners.Insert {
    public func create(
        _ query: GoogleYouTubeContracts.API.ChannelBanners.Insert.Request.CreateQuery,
        _ request: GoogleYouTubeContracts.API.ChannelBanners.Insert.Request.Create
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelBannerResource {
        try await self.contract.channelBanners.insert.create(query, request)
    }
}
