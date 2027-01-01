public import Google_YouTube_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.YouTube.Path.Thumbnails.Set {
    public struct Resumable: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Thumbnails.Set {
    public var resumable: Google.YouTube.Path.Thumbnails.Set.Resumable { .init(contract: contract) }
}

extension Google.YouTube.Path.Thumbnails.Set.Resumable {
    public func create(
        videoId: String,
        onBehalfOfContentOwner: String? = nil,
        fields: String? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.YouTube.Failure) {
        _ = try await self.contract.thumbnails.set.resumable.create(
            GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Request.CreateQuery(videoId: videoId, onBehalfOfContentOwner: onBehalfOfContentOwner, fields: fields),
            GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Request.CreateHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength)
        )
    }

    public func createReply(
        videoId: String,
        onBehalfOfContentOwner: String? = nil,
        fields: String? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.YouTube.Failure) -> HTTP.Reply.Message<GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.thumbnails.set.resumable.create(
            GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Request.CreateQuery(videoId: videoId, onBehalfOfContentOwner: onBehalfOfContentOwner, fields: fields),
            GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Request.CreateHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength)
        )
    }
}
