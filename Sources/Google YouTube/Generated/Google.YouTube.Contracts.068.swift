public import Google_YouTube_Types

extension Google.YouTube.Path.Comments {
    public struct SetModerationStatus: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Comments {
    public var setModerationStatus: Google.YouTube.Path.Comments.SetModerationStatus { .init(contract: contract) }
}

extension Google.YouTube.Path.Comments.SetModerationStatus {
    public func create(
        id: [String],
        moderationStatus: GoogleYouTubeContracts.API.Comments.SetModerationStatus.Request.CreateQuery.ModerationStatus,
        banAuthor: Bool? = nil
    ) async throws(Google.YouTube.Failure) {
        try await self.contract.comments.setModerationStatus.create(
            GoogleYouTubeContracts.API.Comments.SetModerationStatus.Request.CreateQuery(id: id, moderationStatus: moderationStatus, banAuthor: banAuthor)
        )
    }
}
