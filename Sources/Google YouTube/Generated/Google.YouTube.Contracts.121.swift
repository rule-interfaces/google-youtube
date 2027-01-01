public import Google_YouTube_Types

extension Google.YouTube.Path.LiveChat {
    public struct Messages: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.LiveChat {
    public var messages: Google.YouTube.Path.LiveChat.Messages { .init(contract: contract) }
}

extension Google.YouTube.Path.LiveChat.Messages {
    public func list(
        liveChatId: String,
        part: [String],
        hl: String? = nil,
        maxResults: UInt32? = nil,
        pageToken: String? = nil,
        profileImageSize: UInt32? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatMessageListResponse {
        try await self.contract.liveChat.messages.list(
            GoogleYouTubeContracts.API.LiveChat.Messages.Request.ListQuery(
                liveChatId: liveChatId,
                part: part,
                hl: hl,
                maxResults: maxResults,
                pageToken: pageToken,
                profileImageSize: profileImageSize,
                fields: fields
            )
        )
    }

    public func create(
        part: [String],
        fields: String? = nil,
        authorDetails: Google.YouTube.LiveChatMessageAuthorDetails? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.LiveChatMessageSnippet? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatMessage {
        try await self.contract.liveChat.messages.create(
            GoogleYouTubeContracts.API.LiveChat.Messages.Request.CreateQuery(part: part, fields: fields),
            GoogleYouTubeContracts.API.LiveChat.Messages.Request.Create(authorDetails: authorDetails, etag: etag, id: id, kind: kind, snippet: snippet)
        )
    }

    public func delete(id: String) async throws(Google.YouTube.Failure) { try await self.contract.liveChat.messages.delete(GoogleYouTubeContracts.API.LiveChat.Messages.Request.DeleteQuery(id: id)) }
}
