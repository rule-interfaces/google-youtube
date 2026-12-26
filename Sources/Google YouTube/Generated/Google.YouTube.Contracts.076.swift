public import Google_YouTube_Types

extension Google.YouTube.Path.LiveChat {
    public struct Bans: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.LiveChat {
    public var bans: Google.YouTube.Path.LiveChat.Bans { .init(contract: contract) }
}

extension Google.YouTube.Path.LiveChat.Bans {
    public func create(
        _ query: GoogleYouTubeContracts.API.LiveChat.Bans.Request.CreateQuery,
        _ request: GoogleYouTubeContracts.API.LiveChat.Bans.Request.Create
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatBan {
        try await self.contract.liveChat.bans.create(query, request)
    }

    public func delete(id: String) async throws(Google.YouTube.Failure) { try await self.contract.liveChat.bans.delete(GoogleYouTubeContracts.API.LiveChat.Bans.Request.DeleteQuery(id: id)) }
}
