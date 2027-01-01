public import Byte
public import Google_YouTube_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986

extension Google.YouTube.Path.Resumable.Thumbnails {
    public struct Set: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Resumable.Thumbnails {
    public var set: Google.YouTube.Path.Resumable.Thumbnails.Set { .init(contract: contract) }
}

extension Google.YouTube.Path.Resumable.Thumbnails.Set {
    public func send(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleYouTubeContracts.API.Resumable.Thumbnails.Set.Request.SendHeaders,
        _ request: [Byte]
    ) async throws(Google.YouTube.Failure) -> GoogleYouTubeContracts.API.Resumable.Thumbnails.Set.Reply.SendReply {
        try await self.contract.resumable.thumbnails.set.send(url: url, headers, request).body
    }

    public func sendReply(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleYouTubeContracts.API.Resumable.Thumbnails.Set.Request.SendHeaders,
        _ request: [Byte]
    ) async throws(Google.YouTube.Failure)
        -> HTTP.Reply.Message<GoogleYouTubeContracts.API.Resumable.Thumbnails.Set.Reply.SendHeaders, GoogleYouTubeContracts.API.Resumable.Thumbnails.Set.Reply.SendReply>
    {
        try await self.contract.resumable.thumbnails.set.send(url: url, headers, request)
    }
}
