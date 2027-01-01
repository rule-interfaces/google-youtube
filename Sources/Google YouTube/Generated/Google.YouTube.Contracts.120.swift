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
        part: [String],
        fields: String? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.LiveChatBanSnippet? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatBan {
        try await self.contract.liveChat.bans.create(
            GoogleYouTubeContracts.API.LiveChat.Bans.Request.CreateQuery(part: part, fields: fields),
            GoogleYouTubeContracts.API.LiveChat.Bans.Request.Create(etag: etag, id: id, kind: kind, snippet: snippet)
        )
    }

    public func delete(id: String) async throws(Google.YouTube.Failure) { try await self.contract.liveChat.bans.delete(GoogleYouTubeContracts.API.LiveChat.Bans.Request.DeleteQuery(id: id)) }
}
