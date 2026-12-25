extension Google.YouTube.Path {
    public struct Channels: Sendable {
        let contract: Google.YouTube.API
        public func get(
            part: [String],
            categoryId: String? = nil,
            forHandle: String? = nil,
            forUsername: String? = nil,
            hl: String? = nil,
            id: [String]? = nil,
            managedByMe: Bool? = nil,
            maxResults: Int64? = nil,
            mine: Bool? = nil,
            mySubscribers: Bool? = nil,
            onBehalfOfContentOwner: String? = nil,
            pageToken: String? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelListResponse {
            try await self.contract.channels.get(
                Google.YouTube.API.Channels.Request.GetQuery(
                    part: part,
                    categoryId: categoryId,
                    forHandle: forHandle,
                    forUsername: forUsername,
                    hl: hl,
                    id: id,
                    managedByMe: managedByMe,
                    maxResults: maxResults,
                    mine: mine,
                    mySubscribers: mySubscribers,
                    onBehalfOfContentOwner: onBehalfOfContentOwner,
                    pageToken: pageToken
                )
            )
        }
        public func replace(
            _ query: Google.YouTube.API.Channels.Request.ReplaceQuery,
            _ request: Google.YouTube.API.Channels.Request.Replace
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.Channel { try await self.contract.channels.replace(query, request) }
    }
}
