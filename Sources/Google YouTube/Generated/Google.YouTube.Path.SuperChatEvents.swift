extension Google.YouTube.Path {
    public struct SuperChatEvents: Sendable {
        let contract: Google.YouTube.API
        public func get(part: [String], hl: String? = nil, maxResults: Int64? = nil, pageToken: String? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.SuperChatEventListResponse {
            try await self.contract.superChatEvents.get(Google.YouTube.API.SuperChatEvents.Request.GetQuery(part: part, hl: hl, maxResults: maxResults, pageToken: pageToken))
        }
    }
}
