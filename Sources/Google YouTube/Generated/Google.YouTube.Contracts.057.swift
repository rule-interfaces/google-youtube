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
        onBehalfOfContentOwner: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.CaptionListResponse {
        try await self.contract.captions.list(
            GoogleYouTubeContracts.API.Captions.Request.ListQuery(part: part, videoId: videoId, id: id, onBehalfOf: onBehalfOf, onBehalfOfContentOwner: onBehalfOfContentOwner)
        )
    }

    public func create(
        _ query: GoogleYouTubeContracts.API.Captions.Request.CreateQuery,
        _ request: GoogleYouTubeContracts.API.Captions.Request.Create
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption {
        try await self.contract.captions.create(query, request)
    }

    public func replace(
        _ query: GoogleYouTubeContracts.API.Captions.Request.ReplaceQuery,
        _ request: GoogleYouTubeContracts.API.Captions.Request.Replace
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption {
        try await self.contract.captions.replace(query, request)
    }

    public func delete(id: String, onBehalfOf: String? = nil, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) {
        try await self.contract.captions.delete(GoogleYouTubeContracts.API.Captions.Request.DeleteQuery(id: id, onBehalfOf: onBehalfOf, onBehalfOfContentOwner: onBehalfOfContentOwner))
    }
}
