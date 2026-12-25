extension Google.YouTube.Path {
    public struct Subscriptions: Sendable {
        let contract: Google.YouTube.API
        public func get(
            part: [String],
            myRecentSubscribers: Bool? = nil,
            onBehalfOfContentOwner: String? = nil,
            mine: Bool? = nil,
            id: [String]? = nil,
            order: Google.YouTube.API.Subscriptions.Request.GetQuery.Order? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            channelId: String? = nil,
            pageToken: String? = nil,
            forChannelId: String? = nil,
            maxResults: Int64? = nil,
            mySubscribers: Bool? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.SubscriptionListResponse {
            try await self.contract.subscriptions.get(
                Google.YouTube.API.Subscriptions.Request.GetQuery(
                    part: part,
                    myRecentSubscribers: myRecentSubscribers,
                    onBehalfOfContentOwner: onBehalfOfContentOwner,
                    mine: mine,
                    id: id,
                    order: order,
                    onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                    channelId: channelId,
                    pageToken: pageToken,
                    forChannelId: forChannelId,
                    maxResults: maxResults,
                    mySubscribers: mySubscribers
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
