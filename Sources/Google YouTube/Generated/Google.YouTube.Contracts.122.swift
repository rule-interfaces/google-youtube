public import Google_YouTube_Types

extension Google.YouTube.Path.LiveChat.Messages {
    public struct Transition: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.LiveChat.Messages {
    public var transition: Google.YouTube.Path.LiveChat.Messages.Transition { .init(contract: contract) }
}

extension Google.YouTube.Path.LiveChat.Messages.Transition {
    public func create(
        id: String? = nil,
        status: GoogleYouTubeContracts.API.LiveChat.Messages.Transition.Request.CreateQuery.Status? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatMessage {
        try await self.contract.liveChat.messages.transition.create(GoogleYouTubeContracts.API.LiveChat.Messages.Transition.Request.CreateQuery(id: id, status: status, fields: fields))
    }
}
