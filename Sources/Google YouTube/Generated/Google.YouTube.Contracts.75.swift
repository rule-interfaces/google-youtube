extension Google.YouTube.Path {
    public struct Subscriptions: Sendable {
        let contract: Google.YouTube.API
        public func get(
            part: [String],
            channelId: String? = nil,
            forChannelId: String? = nil,
            id: [String]? = nil,
            maxResults: Int64? = nil,
            mine: Bool? = nil,
            myRecentSubscribers: Bool? = nil,
            mySubscribers: Bool? = nil,
            onBehalfOfContentOwner: String? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            order: Google.YouTube.API.Subscriptions.Request.GetQuery.Order? = nil,
            pageToken: String? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.SubscriptionListResponse {
            try await self.contract.subscriptions.get(
                Google.YouTube.API.Subscriptions.Request.GetQuery(
                    part: part,
                    channelId: channelId,
                    forChannelId: forChannelId,
                    id: id,
                    maxResults: maxResults,
                    mine: mine,
                    myRecentSubscribers: myRecentSubscribers,
                    mySubscribers: mySubscribers,
                    onBehalfOfContentOwner: onBehalfOfContentOwner,
                    onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                    order: order,
                    pageToken: pageToken
                )
            )
        }
        public func create(
            _ query: Google.YouTube.API.Subscriptions.Request.CreateQuery,
            _ request: Google.YouTube.API.Subscriptions.Request.Create
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.Subscription { try await self.contract.subscriptions.create(query, request) }
        public func delete(id: String) async throws(Google.YouTube.Failure) { try await self.contract.subscriptions.delete(Google.YouTube.API.Subscriptions.Request.DeleteQuery(id: id)) }
    }
}
