public import Google_YouTube_Types

extension Google.YouTube.Path.LiveChat.Messages {
    public struct Stream: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.LiveChat.Messages {
    public var stream: Google.YouTube.Path.LiveChat.Messages.Stream { .init(contract: contract) }
}

extension Google.YouTube.Path.LiveChat.Messages.Stream {
    public func get(
        hl: String? = nil,
        liveChatId: String? = nil,
        maxResults: UInt32? = nil,
        pageToken: String? = nil,
        part: [String]? = nil,
        profileImageSize: UInt32? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatMessageListResponse {
        try await self.contract.liveChat.messages.stream.get(
            GoogleYouTubeContracts.API.LiveChat.Messages.Stream.Request.GetQuery(
                hl: hl,
                liveChatId: liveChatId,
                maxResults: maxResults,
                pageToken: pageToken,
                part: part,
                profileImageSize: profileImageSize,
                fields: fields
            )
        )
    }
}
