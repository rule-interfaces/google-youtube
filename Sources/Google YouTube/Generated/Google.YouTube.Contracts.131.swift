public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct Subscriptions: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var subscriptions: Google.YouTube.Path.Subscriptions { .init(contract: contract) }
}

extension Google.YouTube.Path.Subscriptions {
    public func list(
        part: [String],
        channelId: String? = nil,
        forChannelId: String? = nil,
        id: [String]? = nil,
        maxResults: UInt32? = nil,
        mine: Bool? = nil,
        myRecentSubscribers: Bool? = nil,
        mySubscribers: Bool? = nil,
        onBehalfOfContentOwner: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        order: GoogleYouTubeContracts.API.Subscriptions.Request.ListQuery.Order? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.SubscriptionListResponse {
        try await self.contract.subscriptions.list(
            GoogleYouTubeContracts.API.Subscriptions.Request.ListQuery(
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
                pageToken: pageToken,
                fields: fields
            )
        )
    }

    public func create(
        part: [String],
        fields: String? = nil,
        contentDetails: Google.YouTube.SubscriptionContentDetails? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.SubscriptionSnippet? = nil,
        subscriberSnippet: Google.YouTube.SubscriptionSubscriberSnippet? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Subscription {
        try await self.contract.subscriptions.create(
            GoogleYouTubeContracts.API.Subscriptions.Request.CreateQuery(part: part, fields: fields),
            GoogleYouTubeContracts.API.Subscriptions.Request.Create(contentDetails: contentDetails, etag: etag, id: id, kind: kind, snippet: snippet, subscriberSnippet: subscriberSnippet)
        )
    }

    public func delete(id: String) async throws(Google.YouTube.Failure) { try await self.contract.subscriptions.delete(GoogleYouTubeContracts.API.Subscriptions.Request.DeleteQuery(id: id)) }
}
