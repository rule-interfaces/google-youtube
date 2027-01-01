public import Google_YouTube_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.YouTube.Path.PlaylistImages {
    public struct Resumable: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.PlaylistImages {
    public var resumable: Google.YouTube.Path.PlaylistImages.Resumable { .init(contract: contract) }
}

extension Google.YouTube.Path.PlaylistImages.Resumable {
    public func create(
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        part: [String]? = nil,
        fields: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.PlaylistImageSnippet? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.YouTube.Failure) {
        _ = try await self.contract.playlistImages.resumable.create(
            GoogleYouTubeContracts.API.PlaylistImages.Resumable.Request.CreateQuery(
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                part: part,
                fields: fields
            ),
            GoogleYouTubeContracts.API.PlaylistImages.Resumable.Request.CreateHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleYouTubeContracts.API.PlaylistImages.Resumable.Request.Create(id: id, kind: kind, snippet: snippet)
        )
    }

    public func replace(
        onBehalfOfContentOwner: String? = nil,
        part: [String]? = nil,
        fields: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.PlaylistImageSnippet? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.YouTube.Failure) {
        _ = try await self.contract.playlistImages.resumable.replace(
            GoogleYouTubeContracts.API.PlaylistImages.Resumable.Request.ReplaceQuery(onBehalfOfContentOwner: onBehalfOfContentOwner, part: part, fields: fields),
            GoogleYouTubeContracts.API.PlaylistImages.Resumable.Request.ReplaceHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleYouTubeContracts.API.PlaylistImages.Resumable.Request.Replace(id: id, kind: kind, snippet: snippet)
        )
    }

    public func createReply(
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        part: [String]? = nil,
        fields: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.PlaylistImageSnippet? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.YouTube.Failure) -> HTTP.Reply.Message<GoogleYouTubeContracts.API.PlaylistImages.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.playlistImages.resumable.create(
            GoogleYouTubeContracts.API.PlaylistImages.Resumable.Request.CreateQuery(
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                part: part,
                fields: fields
            ),
            GoogleYouTubeContracts.API.PlaylistImages.Resumable.Request.CreateHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleYouTubeContracts.API.PlaylistImages.Resumable.Request.Create(id: id, kind: kind, snippet: snippet)
        )
    }

    public func replaceReply(
        onBehalfOfContentOwner: String? = nil,
        part: [String]? = nil,
        fields: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.PlaylistImageSnippet? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.YouTube.Failure) -> HTTP.Reply.Message<GoogleYouTubeContracts.API.PlaylistImages.Resumable.Reply.ReplaceHeaders, HTTP.Reply.Nothing> {
        try await self.contract.playlistImages.resumable.replace(
            GoogleYouTubeContracts.API.PlaylistImages.Resumable.Request.ReplaceQuery(onBehalfOfContentOwner: onBehalfOfContentOwner, part: part, fields: fields),
            GoogleYouTubeContracts.API.PlaylistImages.Resumable.Request.ReplaceHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleYouTubeContracts.API.PlaylistImages.Resumable.Request.Replace(id: id, kind: kind, snippet: snippet)
        )
    }
}
