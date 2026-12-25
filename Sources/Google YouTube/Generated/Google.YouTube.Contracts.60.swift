extension Google.YouTube.Path {
    public struct ChannelSections: Sendable {
        let contract: Google.YouTube.API
        public func get(
            part: [String],
            channelId: String? = nil,
            hl: String? = nil,
            id: [String]? = nil,
            mine: Bool? = nil,
            onBehalfOfContentOwner: String? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelSectionListResponse {
            try await self.contract.channelSections.get(
                Google.YouTube.API.ChannelSections.Request.GetQuery(part: part, channelId: channelId, hl: hl, id: id, mine: mine, onBehalfOfContentOwner: onBehalfOfContentOwner)
            )
        }
        public func create(
            _ query: Google.YouTube.API.ChannelSections.Request.CreateQuery,
            _ request: Google.YouTube.API.ChannelSections.Request.Create
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelSection { try await self.contract.channelSections.create(query, request) }
        public func replace(
            _ query: Google.YouTube.API.ChannelSections.Request.ReplaceQuery,
            _ request: Google.YouTube.API.ChannelSections.Request.Replace
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelSection { try await self.contract.channelSections.replace(query, request) }
        public func delete(id: String, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) {
            try await self.contract.channelSections.delete(Google.YouTube.API.ChannelSections.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner))
        }
    }
}
