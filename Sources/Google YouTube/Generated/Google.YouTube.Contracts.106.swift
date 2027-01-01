public import Byte
public import Google_YouTube_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986

extension Google.YouTube.Path.Resumable.Watermarks {
    public struct Set: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Resumable.Watermarks {
    public var set: Google.YouTube.Path.Resumable.Watermarks.Set { .init(contract: contract) }
}

extension Google.YouTube.Path.Resumable.Watermarks.Set {
    public func send(url: IETF.RFC.`3986`.URI, _ headers: GoogleYouTubeContracts.API.Resumable.Watermarks.Set.Request.SendHeaders, _ request: [Byte]) async throws(Google.YouTube.Failure) {
        _ = try await self.contract.resumable.watermarks.set.send(url: url, headers, request)
    }

    public func sendReply(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleYouTubeContracts.API.Resumable.Watermarks.Set.Request.SendHeaders,
        _ request: [Byte]
    ) async throws(Google.YouTube.Failure) -> HTTP.Reply.Message<GoogleYouTubeContracts.API.Resumable.Watermarks.Set.Reply.SendHeaders, HTTP.Reply.Nothing> {
        try await self.contract.resumable.watermarks.set.send(url: url, headers, request)
    }
}
