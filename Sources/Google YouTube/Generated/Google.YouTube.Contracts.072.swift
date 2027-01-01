public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct Captions: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var captions: Google.YouTube.Path.Captions { .init(contract: contract) }
}

extension Google.YouTube.Path.Captions {
    public func list(
        part: [String],
        videoId: String,
        id: [String]? = nil,
        onBehalfOf: String? = nil,
        onBehalfOfContentOwner: String? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.CaptionListResponse {
        try await self.contract.captions.list(
            GoogleYouTubeContracts.API.Captions.Request.ListQuery(part: part, videoId: videoId, id: id, onBehalfOf: onBehalfOf, onBehalfOfContentOwner: onBehalfOfContentOwner, fields: fields)
        )
    }

    public func create(
        part: [String],
        onBehalfOf: String? = nil,
        onBehalfOfContentOwner: String? = nil,
        sync: Bool? = nil,
        fields: String? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.CaptionSnippet? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption {
        try await self.contract.captions.create(
            GoogleYouTubeContracts.API.Captions.Request.CreateQuery(part: part, onBehalfOf: onBehalfOf, onBehalfOfContentOwner: onBehalfOfContentOwner, sync: sync, fields: fields),
            GoogleYouTubeContracts.API.Captions.Request.Create(etag: etag, id: id, kind: kind, snippet: snippet)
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
        snippet: Google.YouTube.CaptionSnippet? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption {
        try await self.contract.captions.replace(
            GoogleYouTubeContracts.API.Captions.Request.ReplaceQuery(part: part, onBehalfOf: onBehalfOf, onBehalfOfContentOwner: onBehalfOfContentOwner, sync: sync, fields: fields),
            GoogleYouTubeContracts.API.Captions.Request.Replace(etag: etag, id: id, kind: kind, snippet: snippet)
        )
    }

    public func delete(id: String, onBehalfOf: String? = nil, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) {
        try await self.contract.captions.delete(GoogleYouTubeContracts.API.Captions.Request.DeleteQuery(id: id, onBehalfOf: onBehalfOf, onBehalfOfContentOwner: onBehalfOfContentOwner))
    }
}
