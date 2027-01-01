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
        channelId: String? = nil,
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        fields: String? = nil,
        etag: String? = nil,
        kind: String? = nil,
        url: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelBannerResource {
        try await self.contract.channelBanners.insert.create(
            GoogleYouTubeContracts.API.ChannelBanners.Insert.Request.CreateQuery(
                channelId: channelId,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                fields: fields
            ),
            GoogleYouTubeContracts.API.ChannelBanners.Insert.Request.Create(etag: etag, kind: kind, url: url)
        )
    }
}
