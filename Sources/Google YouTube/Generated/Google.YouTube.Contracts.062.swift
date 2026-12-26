public import Byte
public import Google_YouTube_Types

extension Google.YouTube.Path.ChannelBanners.Insert {
    public struct Upload: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.ChannelBanners.Insert {
    public var upload: Google.YouTube.Path.ChannelBanners.Insert.Upload { .init(contract: contract) }
}

extension Google.YouTube.Path.ChannelBanners.Insert.Upload {
    public func create(
        _ query: GoogleYouTubeContracts.API.ChannelBanners.Insert.Upload.Request.CreateQuery,
        _ request: [Byte]
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelBannerResource {
        try await self.contract.channelBanners.insert.upload.create(query, request)
    }
}
