public import Byte
public import Google_YouTube_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986

extension Google.YouTube.Path.Resumable.PlaylistImages {
    public struct Update: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Resumable.PlaylistImages {
    public var update: Google.YouTube.Path.Resumable.PlaylistImages.Update { .init(contract: contract) }
}

extension Google.YouTube.Path.Resumable.PlaylistImages.Update {
    public func send(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleYouTubeContracts.API.Resumable.PlaylistImages.Update.Request.SendHeaders,
        _ request: [Byte]
    ) async throws(Google.YouTube.Failure) -> GoogleYouTubeContracts.API.Resumable.PlaylistImages.Update.Reply.SendReply {
        try await self.contract.resumable.playlistImages.update.send(url: url, headers, request).body
    }

    public func sendReply(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleYouTubeContracts.API.Resumable.PlaylistImages.Update.Request.SendHeaders,
        _ request: [Byte]
    ) async throws(Google.YouTube.Failure)
        -> HTTP.Reply.Message<GoogleYouTubeContracts.API.Resumable.PlaylistImages.Update.Reply.SendHeaders, GoogleYouTubeContracts.API.Resumable.PlaylistImages.Update.Reply.SendReply>
    {
        try await self.contract.resumable.playlistImages.update.send(url: url, headers, request)
    }
}
