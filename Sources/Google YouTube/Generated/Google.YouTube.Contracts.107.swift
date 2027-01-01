public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct ChannelSections: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var channelSections: Google.YouTube.Path.ChannelSections { .init(contract: contract) }
}

extension Google.YouTube.Path.ChannelSections {
    public func list(
        part: [String],
        channelId: String? = nil,
        hl: String? = nil,
        id: [String]? = nil,
        mine: Bool? = nil,
        onBehalfOfContentOwner: String? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelSectionListResponse {
        try await self.contract.channelSections.list(
            GoogleYouTubeContracts.API.ChannelSections.Request.ListQuery(part: part, channelId: channelId, hl: hl, id: id, mine: mine, onBehalfOfContentOwner: onBehalfOfContentOwner, fields: fields)
        )
    }

    public func create(
        part: [String],
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        fields: String? = nil,
        contentDetails: Google.YouTube.ChannelSectionContentDetails? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        localizations: [String: Google.YouTube.ChannelSectionLocalization]? = nil,
        snippet: Google.YouTube.ChannelSectionSnippet? = nil,
        targeting: Google.YouTube.ChannelSectionTargeting? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelSection {
        try await self.contract.channelSections.create(
            GoogleYouTubeContracts.API.ChannelSections.Request.CreateQuery(
                part: part,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                fields: fields
            ),
            GoogleYouTubeContracts.API.ChannelSections.Request.Create(
                contentDetails: contentDetails,
                etag: etag,
                id: id,
                kind: kind,
                localizations: localizations,
                snippet: snippet,
                targeting: targeting
            )
        )
    }

    public func replace(
        part: [String],
        onBehalfOfContentOwner: String? = nil,
        fields: String? = nil,
        contentDetails: Google.YouTube.ChannelSectionContentDetails? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        localizations: [String: Google.YouTube.ChannelSectionLocalization]? = nil,
        snippet: Google.YouTube.ChannelSectionSnippet? = nil,
        targeting: Google.YouTube.ChannelSectionTargeting? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelSection {
        try await self.contract.channelSections.replace(
            GoogleYouTubeContracts.API.ChannelSections.Request.ReplaceQuery(part: part, onBehalfOfContentOwner: onBehalfOfContentOwner, fields: fields),
            GoogleYouTubeContracts.API.ChannelSections.Request.Replace(
                contentDetails: contentDetails,
                etag: etag,
                id: id,
                kind: kind,
                localizations: localizations,
                snippet: snippet,
                targeting: targeting
            )
        )
    }

    public func delete(id: String, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) {
        try await self.contract.channelSections.delete(GoogleYouTubeContracts.API.ChannelSections.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner))
    }
}
