public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct LiveStreams: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var liveStreams: Google.YouTube.Path.LiveStreams { .init(contract: contract) }
}

extension Google.YouTube.Path.LiveStreams {
    public func list(
        part: [String],
        id: [String]? = nil,
        maxResults: UInt32? = nil,
        mine: Bool? = nil,
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveStreamListResponse {
        try await self.contract.liveStreams.list(
            GoogleYouTubeContracts.API.LiveStreams.Request.ListQuery(
                part: part,
                id: id,
                maxResults: maxResults,
                mine: mine,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                pageToken: pageToken,
                fields: fields
            )
        )
    }

    public func create(
        part: [String],
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        fields: String? = nil,
        cdn: Google.YouTube.CdnSettings? = nil,
        contentDetails: Google.YouTube.LiveStreamContentDetails? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.LiveStreamSnippet? = nil,
        status: Google.YouTube.LiveStreamStatus? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveStream {
        try await self.contract.liveStreams.create(
            GoogleYouTubeContracts.API.LiveStreams.Request.CreateQuery(
                part: part,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                fields: fields
            ),
            GoogleYouTubeContracts.API.LiveStreams.Request.Create(cdn: cdn, contentDetails: contentDetails, etag: etag, id: id, kind: kind, snippet: snippet, status: status)
        )
    }

    public func replace(
        part: [String],
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        fields: String? = nil,
        cdn: Google.YouTube.CdnSettings? = nil,
        contentDetails: Google.YouTube.LiveStreamContentDetails? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.LiveStreamSnippet? = nil,
        status: Google.YouTube.LiveStreamStatus? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveStream {
        try await self.contract.liveStreams.replace(
            GoogleYouTubeContracts.API.LiveStreams.Request.ReplaceQuery(
                part: part,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                fields: fields
            ),
            GoogleYouTubeContracts.API.LiveStreams.Request.Replace(cdn: cdn, contentDetails: contentDetails, etag: etag, id: id, kind: kind, snippet: snippet, status: status)
        )
    }

    public func delete(id: String, onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil) async throws(Google.YouTube.Failure) {
        try await self.contract.liveStreams.delete(
            GoogleYouTubeContracts.API.LiveStreams.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner, onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel)
        )
    }
}
