public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct Comments: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var comments: Google.YouTube.Path.Comments { .init(contract: contract) }
}

extension Google.YouTube.Path.Comments {
    public func list(
        part: [String],
        id: [String]? = nil,
        maxResults: UInt32? = nil,
        pageToken: String? = nil,
        parentId: String? = nil,
        textFormat: GoogleYouTubeContracts.API.Comments.Request.ListQuery.TextFormat? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.CommentListResponse {
        try await self.contract.comments.list(
            GoogleYouTubeContracts.API.Comments.Request.ListQuery(part: part, id: id, maxResults: maxResults, pageToken: pageToken, parentId: parentId, textFormat: textFormat)
        )
    }

    public func create(
        _ query: GoogleYouTubeContracts.API.Comments.Request.CreateQuery,
        _ request: GoogleYouTubeContracts.API.Comments.Request.Create
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Comment {
        try await self.contract.comments.create(query, request)
    }

    public func replace(
        _ query: GoogleYouTubeContracts.API.Comments.Request.ReplaceQuery,
        _ request: GoogleYouTubeContracts.API.Comments.Request.Replace
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Comment {
        try await self.contract.comments.replace(query, request)
    }

    public func delete(id: String) async throws(Google.YouTube.Failure) { try await self.contract.comments.delete(GoogleYouTubeContracts.API.Comments.Request.DeleteQuery(id: id)) }
}
