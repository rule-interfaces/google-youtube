public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct ChannelBanners: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var channelBanners: Google.YouTube.Path.ChannelBanners { .init(contract: contract) }
}
