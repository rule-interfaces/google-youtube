public import Google_YouTube_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_4648

extension Google.YouTube.Path.Watermarks.Set {
    public struct Resumable: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Watermarks.Set {
    public var resumable: Google.YouTube.Path.Watermarks.Set.Resumable { .init(contract: contract) }
}

extension Google.YouTube.Path.Watermarks.Set.Resumable {
    public func create(
        channelId: String,
        timing: Google.YouTube.InvideoTiming,
        onBehalfOfContentOwner: String? = nil,
        imageBytes: IETF.RFC.`4648`.Base64.Bytes? = nil,
        imageUrl: String? = nil,
        position: Google.YouTube.InvideoPosition? = nil,
        targetChannelId: String? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.YouTube.Failure) {
        _ = try await self.contract.watermarks.set.resumable.create(
            GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Request.CreateQuery(channelId: channelId, onBehalfOfContentOwner: onBehalfOfContentOwner),
            GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Request.CreateHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Request.Create(timing: timing, imageBytes: imageBytes, imageUrl: imageUrl, position: position, targetChannelId: targetChannelId)
        )
    }

    public func createReply(
        channelId: String,
        timing: Google.YouTube.InvideoTiming,
        onBehalfOfContentOwner: String? = nil,
        imageBytes: IETF.RFC.`4648`.Base64.Bytes? = nil,
        imageUrl: String? = nil,
        position: Google.YouTube.InvideoPosition? = nil,
        targetChannelId: String? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.YouTube.Failure) -> HTTP.Reply.Message<GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.watermarks.set.resumable.create(
            GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Request.CreateQuery(channelId: channelId, onBehalfOfContentOwner: onBehalfOfContentOwner),
            GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Request.CreateHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Request.Create(timing: timing, imageBytes: imageBytes, imageUrl: imageUrl, position: position, targetChannelId: targetChannelId)
        )
    }
}
