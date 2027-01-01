public import Byte
public import Google_YouTube_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986

extension Google.YouTube.Path.Resumable {
    public struct PlaylistImages: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Resumable {
    public var playlistImages: Google.YouTube.Path.Resumable.PlaylistImages { .init(contract: contract) }
}

extension Google.YouTube.Path.Resumable.PlaylistImages {
    public func send(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleYouTubeContracts.API.Resumable.PlaylistImages.Request.SendHeaders,
        _ request: [Byte]
    ) async throws(Google.YouTube.Failure) -> GoogleYouTubeContracts.API.Resumable.PlaylistImages.Reply.SendReply {
        try await self.contract.resumable.playlistImages.send(url: url, headers, request).body
    }

    public func sendReply(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleYouTubeContracts.API.Resumable.PlaylistImages.Request.SendHeaders,
        _ request: [Byte]
    ) async throws(Google.YouTube.Failure)
        -> HTTP.Reply.Message<GoogleYouTubeContracts.API.Resumable.PlaylistImages.Reply.SendHeaders, GoogleYouTubeContracts.API.Resumable.PlaylistImages.Reply.SendReply>
    {
        try await self.contract.resumable.playlistImages.send(url: url, headers, request)
    }
}
