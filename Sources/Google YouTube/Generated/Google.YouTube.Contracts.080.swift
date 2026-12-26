public import Google_YouTube_Types

extension Google.YouTube.Path.LiveChat {
    public struct Moderators: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.LiveChat {
    public var moderators: Google.YouTube.Path.LiveChat.Moderators { .init(contract: contract) }
}

extension Google.YouTube.Path.LiveChat.Moderators {
    public func list(liveChatId: String, part: [String], maxResults: UInt32? = nil, pageToken: String? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatModeratorListResponse {
        try await self.contract.liveChat.moderators.list(
            GoogleYouTubeContracts.API.LiveChat.Moderators.Request.ListQuery(liveChatId: liveChatId, part: part, maxResults: maxResults, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleYouTubeContracts.API.LiveChat.Moderators.Request.CreateQuery,
        _ request: GoogleYouTubeContracts.API.LiveChat.Moderators.Request.Create
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatModerator {
        try await self.contract.liveChat.moderators.create(query, request)
    }

    public func delete(id: String) async throws(Google.YouTube.Failure) {
        try await self.contract.liveChat.moderators.delete(GoogleYouTubeContracts.API.LiveChat.Moderators.Request.DeleteQuery(id: id))
    }
}
