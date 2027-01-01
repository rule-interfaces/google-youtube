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
        textFormat: GoogleYouTubeContracts.API.Comments.Request.ListQuery.TextFormat? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.CommentListResponse {
        try await self.contract.comments.list(
            GoogleYouTubeContracts.API.Comments.Request.ListQuery(part: part, id: id, maxResults: maxResults, pageToken: pageToken, parentId: parentId, textFormat: textFormat, fields: fields)
        )
    }

    public func create(
        part: [String],
        fields: String? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.CommentSnippet? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Comment {
        try await self.contract.comments.create(
            GoogleYouTubeContracts.API.Comments.Request.CreateQuery(part: part, fields: fields),
            GoogleYouTubeContracts.API.Comments.Request.Create(etag: etag, id: id, kind: kind, snippet: snippet)
        )
    }

    public func replace(
        part: [String],
        fields: String? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        snippet: Google.YouTube.CommentSnippet? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Comment {
        try await self.contract.comments.replace(
            GoogleYouTubeContracts.API.Comments.Request.ReplaceQuery(part: part, fields: fields),
            GoogleYouTubeContracts.API.Comments.Request.Replace(etag: etag, id: id, kind: kind, snippet: snippet)
        )
    }

    public func delete(id: String) async throws(Google.YouTube.Failure) { try await self.contract.comments.delete(GoogleYouTubeContracts.API.Comments.Request.DeleteQuery(id: id)) }
}
