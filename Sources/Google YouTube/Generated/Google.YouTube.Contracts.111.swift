public import Google_YouTube_Types

extension Google.YouTube.Path.Comments {
    public struct MarkAsSpam: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Comments {
    public var markAsSpam: Google.YouTube.Path.Comments.MarkAsSpam { .init(contract: contract) }
}

extension Google.YouTube.Path.Comments.MarkAsSpam {
    public func create(id: [String]) async throws(Google.YouTube.Failure) {
        try await self.contract.comments.markAsSpam.create(GoogleYouTubeContracts.API.Comments.MarkAsSpam.Request.CreateQuery(id: id))
    }
}
