public import Google_YouTube_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.YouTube.Path.ChannelBanners.Insert {
    public struct Resumable: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.ChannelBanners.Insert {
    public var resumable: Google.YouTube.Path.ChannelBanners.Insert.Resumable { .init(contract: contract) }
}

extension Google.YouTube.Path.ChannelBanners.Insert.Resumable {
    public func create(
        channelId: String? = nil,
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        fields: String? = nil,
        etag: String? = nil,
        kind: String? = nil,
        url: String? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.YouTube.Failure) {
        _ = try await self.contract.channelBanners.insert.resumable.create(
            GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Request.CreateQuery(
                channelId: channelId,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                fields: fields
            ),
            GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Request.CreateHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Request.Create(etag: etag, kind: kind, url: url)
        )
    }

    public func createReply(
        channelId: String? = nil,
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        fields: String? = nil,
        etag: String? = nil,
        kind: String? = nil,
        url: String? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.YouTube.Failure) -> HTTP.Reply.Message<GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.channelBanners.insert.resumable.create(
            GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Request.CreateQuery(
                channelId: channelId,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                fields: fields
            ),
            GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Request.CreateHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Request.Create(etag: etag, kind: kind, url: url)
        )
    }
}
