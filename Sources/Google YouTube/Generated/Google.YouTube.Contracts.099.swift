public import Byte
public import Google_YouTube_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986

extension Google.YouTube.Path.Resumable {
    public struct ChannelBanners: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Resumable {
    public var channelBanners: Google.YouTube.Path.Resumable.ChannelBanners { .init(contract: contract) }
}

extension Google.YouTube.Path.Resumable.ChannelBanners {
    public func send(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleYouTubeContracts.API.Resumable.ChannelBanners.Request.SendHeaders,
        _ request: [Byte]
    ) async throws(Google.YouTube.Failure) -> GoogleYouTubeContracts.API.Resumable.ChannelBanners.Reply.SendReply {
        try await self.contract.resumable.channelBanners.send(url: url, headers, request).body
    }

    public func sendReply(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleYouTubeContracts.API.Resumable.ChannelBanners.Request.SendHeaders,
        _ request: [Byte]
    ) async throws(Google.YouTube.Failure)
        -> HTTP.Reply.Message<GoogleYouTubeContracts.API.Resumable.ChannelBanners.Reply.SendHeaders, GoogleYouTubeContracts.API.Resumable.ChannelBanners.Reply.SendReply>
    {
        try await self.contract.resumable.channelBanners.send(url: url, headers, request)
    }
}
