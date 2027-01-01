public import Google_YouTube_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.YouTube.Path.Captions {
    public struct Resumable: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Captions {
    public var resumable: Google.YouTube.Path.Captions.Resumable { .init(contract: contract) }
}

extension Google.YouTube.Path.Captions.Resumable {
    public func create(
        part: [String],
        onBehalfOf: String? = nil,
        onBehalfOfContentOwner: String? = nil,
        sync: Bool? = nil,
        fields: String? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.CaptionSnippet? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.YouTube.Failure) {
        _ = try await self.contract.captions.resumable.create(
            GoogleYouTubeContracts.API.Captions.Resumable.Request.CreateQuery(part: part, onBehalfOf: onBehalfOf, onBehalfOfContentOwner: onBehalfOfContentOwner, sync: sync, fields: fields),
            GoogleYouTubeContracts.API.Captions.Resumable.Request.CreateHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleYouTubeContracts.API.Captions.Resumable.Request.Create(etag: etag, id: id, kind: kind, snippet: snippet)
        )
    }

    public func replace(
        part: [String],
        onBehalfOf: String? = nil,
        onBehalfOfContentOwner: String? = nil,
        sync: Bool? = nil,
        fields: String? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.CaptionSnippet? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.YouTube.Failure) {
        _ = try await self.contract.captions.resumable.replace(
            GoogleYouTubeContracts.API.Captions.Resumable.Request.ReplaceQuery(part: part, onBehalfOf: onBehalfOf, onBehalfOfContentOwner: onBehalfOfContentOwner, sync: sync, fields: fields),
            GoogleYouTubeContracts.API.Captions.Resumable.Request.ReplaceHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleYouTubeContracts.API.Captions.Resumable.Request.Replace(etag: etag, id: id, kind: kind, snippet: snippet)
        )
    }

    public func createReply(
        part: [String],
        onBehalfOf: String? = nil,
        onBehalfOfContentOwner: String? = nil,
        sync: Bool? = nil,
        fields: String? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.CaptionSnippet? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.YouTube.Failure) -> HTTP.Reply.Message<GoogleYouTubeContracts.API.Captions.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.captions.resumable.create(
            GoogleYouTubeContracts.API.Captions.Resumable.Request.CreateQuery(part: part, onBehalfOf: onBehalfOf, onBehalfOfContentOwner: onBehalfOfContentOwner, sync: sync, fields: fields),
            GoogleYouTubeContracts.API.Captions.Resumable.Request.CreateHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleYouTubeContracts.API.Captions.Resumable.Request.Create(etag: etag, id: id, kind: kind, snippet: snippet)
        )
    }

    public func replaceReply(
        part: [String],
        onBehalfOf: String? = nil,
        onBehalfOfContentOwner: String? = nil,
        sync: Bool? = nil,
        fields: String? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.CaptionSnippet? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.YouTube.Failure) -> HTTP.Reply.Message<GoogleYouTubeContracts.API.Captions.Resumable.Reply.ReplaceHeaders, HTTP.Reply.Nothing> {
        try await self.contract.captions.resumable.replace(
            GoogleYouTubeContracts.API.Captions.Resumable.Request.ReplaceQuery(part: part, onBehalfOf: onBehalfOf, onBehalfOfContentOwner: onBehalfOfContentOwner, sync: sync, fields: fields),
            GoogleYouTubeContracts.API.Captions.Resumable.Request.ReplaceHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleYouTubeContracts.API.Captions.Resumable.Request.Replace(etag: etag, id: id, kind: kind, snippet: snippet)
        )
    }
}
