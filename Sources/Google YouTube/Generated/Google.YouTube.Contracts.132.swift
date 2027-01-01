public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct SuperChatEvents: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var superChatEvents: Google.YouTube.Path.SuperChatEvents { .init(contract: contract) }
}

extension Google.YouTube.Path.SuperChatEvents {
    public func list(
        part: [String],
        hl: String? = nil,
        maxResults: UInt32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.SuperChatEventListResponse {
        try await self.contract.superChatEvents.list(GoogleYouTubeContracts.API.SuperChatEvents.Request.ListQuery(part: part, hl: hl, maxResults: maxResults, pageToken: pageToken, fields: fields))
    }
}
