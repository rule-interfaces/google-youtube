public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct CommentThreads: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var commentThreads: Google.YouTube.Path.CommentThreads { .init(contract: contract) }
}

extension Google.YouTube.Path.CommentThreads {
    public func list(
        part: [String],
        allThreadsRelatedToChannelId: String? = nil,
        channelId: String? = nil,
        id: [String]? = nil,
        maxResults: UInt32? = nil,
        moderationStatus: GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery.ModerationStatus? = nil,
        order: GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery.Order? = nil,
        pageToken: String? = nil,
        searchTerms: String? = nil,
        textFormat: GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery.TextFormat? = nil,
        videoId: String? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.CommentThreadListResponse {
        try await self.contract.commentThreads.list(
            GoogleYouTubeContracts.API.CommentThreads.Request.ListQuery(
                part: part,
                allThreadsRelatedToChannelId: allThreadsRelatedToChannelId,
                channelId: channelId,
                id: id,
                maxResults: maxResults,
                moderationStatus: moderationStatus,
                order: order,
                pageToken: pageToken,
                searchTerms: searchTerms,
                textFormat: textFormat,
                videoId: videoId,
                fields: fields
            )
        )
    }

    public func create(
        part: [String],
        fields: String? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        replies: Google.YouTube.CommentThreadReplies? = nil,
        snippet: Google.YouTube.CommentThreadSnippet? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.CommentThread {
        try await self.contract.commentThreads.create(
            GoogleYouTubeContracts.API.CommentThreads.Request.CreateQuery(part: part, fields: fields),
            GoogleYouTubeContracts.API.CommentThreads.Request.Create(etag: etag, id: id, kind: kind, replies: replies, snippet: snippet)
        )
    }
}
