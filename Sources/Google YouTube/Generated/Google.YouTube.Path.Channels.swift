extension Google.YouTube.Path {
    public struct Channels: Sendable {
        let contract: Google.YouTube.API
        public func get(
            part: [String],
            maxResults: Int64? = nil,
            onBehalfOfContentOwner: String? = nil,
            forUsername: String? = nil,
            mySubscribers: Bool? = nil,
            forHandle: String? = nil,
            hl: String? = nil,
            id: [String]? = nil,
            mine: Bool? = nil,
            pageToken: String? = nil,
            categoryId: String? = nil,
            managedByMe: Bool? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelListResponse {
            try await self.contract.channels.get(
                Google.YouTube.API.Channels.Request.GetQuery(
                    part: part,
                    maxResults: maxResults,
                    onBehalfOfContentOwner: onBehalfOfContentOwner,
                    forUsername: forUsername,
                    mySubscribers: mySubscribers,
                    forHandle: forHandle,
                    hl: hl,
                    id: id,
                    mine: mine,
                    pageToken: pageToken,
                    categoryId: categoryId,
                    managedByMe: managedByMe
                )
            )
        }
        public func replace(
            _ query: Google.YouTube.API.Channels.Request.ReplaceQuery,
            _ request: Google.YouTube.API.Channels.Request.Replace
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.Channel { try await self.contract.channels.replace(query, request) }
    }
}
