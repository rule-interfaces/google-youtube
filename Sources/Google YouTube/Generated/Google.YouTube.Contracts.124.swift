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
    public func list(
        liveChatId: String,
        part: [String],
        maxResults: UInt32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatModeratorListResponse {
        try await self.contract.liveChat.moderators.list(
            GoogleYouTubeContracts.API.LiveChat.Moderators.Request.ListQuery(liveChatId: liveChatId, part: part, maxResults: maxResults, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        part: [String],
        fields: String? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.LiveChatModeratorSnippet? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatModerator {
        try await self.contract.liveChat.moderators.create(
            GoogleYouTubeContracts.API.LiveChat.Moderators.Request.CreateQuery(part: part, fields: fields),
            GoogleYouTubeContracts.API.LiveChat.Moderators.Request.Create(etag: etag, id: id, kind: kind, snippet: snippet)
        )
    }

    public func delete(id: String) async throws(Google.YouTube.Failure) {
        try await self.contract.liveChat.moderators.delete(GoogleYouTubeContracts.API.LiveChat.Moderators.Request.DeleteQuery(id: id))
    }
}
