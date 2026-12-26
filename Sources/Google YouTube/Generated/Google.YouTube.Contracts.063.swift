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
        onBehalfOfContentOwner: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelSectionListResponse {
        try await self.contract.channelSections.list(
            GoogleYouTubeContracts.API.ChannelSections.Request.ListQuery(part: part, channelId: channelId, hl: hl, id: id, mine: mine, onBehalfOfContentOwner: onBehalfOfContentOwner)
        )
    }

    public func create(
        _ query: GoogleYouTubeContracts.API.ChannelSections.Request.CreateQuery,
        _ request: GoogleYouTubeContracts.API.ChannelSections.Request.Create
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelSection {
        try await self.contract.channelSections.create(query, request)
    }

    public func replace(
        _ query: GoogleYouTubeContracts.API.ChannelSections.Request.ReplaceQuery,
        _ request: GoogleYouTubeContracts.API.ChannelSections.Request.Replace
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelSection {
        try await self.contract.channelSections.replace(query, request)
    }

    public func delete(id: String, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) {
        try await self.contract.channelSections.delete(GoogleYouTubeContracts.API.ChannelSections.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner))
    }
}
