public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct Channels: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var channels: Google.YouTube.Path.Channels { .init(contract: contract) }
}

extension Google.YouTube.Path.Channels {
    public func list(
        part: [String],
        categoryId: String? = nil,
        forHandle: String? = nil,
        forUsername: String? = nil,
        hl: String? = nil,
        id: [String]? = nil,
        managedByMe: Bool? = nil,
        maxResults: UInt32? = nil,
        mine: Bool? = nil,
        mySubscribers: Bool? = nil,
        onBehalfOfContentOwner: String? = nil,
        pageToken: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelListResponse {
        try await self.contract.channels.list(
            GoogleYouTubeContracts.API.Channels.Request.ListQuery(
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
        _ query: GoogleYouTubeContracts.API.Channels.Request.ReplaceQuery,
        _ request: GoogleYouTubeContracts.API.Channels.Request.Replace
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Channel {
        try await self.contract.channels.replace(query, request)
    }
}
