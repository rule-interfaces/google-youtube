public import Google_YouTube_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import IETF_RFC_3986

extension Google.YouTube.Path.Resumable {
    public struct Captions: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Resumable {
    public var captions: Google.YouTube.Path.Resumable.Captions { .init(contract: contract) }
}

extension Google.YouTube.Path.Resumable.Captions {
    public func send(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleYouTubeContracts.API.Resumable.Captions.Request.SendHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.YouTube.Failure) -> GoogleYouTubeContracts.API.Resumable.Captions.Reply.SendReply {
        try await self.contract.resumable.captions.send(url: url, headers, request).body
    }

    public func sendReply(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleYouTubeContracts.API.Resumable.Captions.Request.SendHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.YouTube.Failure) -> HTTP.Reply.Message<GoogleYouTubeContracts.API.Resumable.Captions.Reply.SendHeaders, GoogleYouTubeContracts.API.Resumable.Captions.Reply.SendReply> {
        try await self.contract.resumable.captions.send(url: url, headers, request)
    }
}
