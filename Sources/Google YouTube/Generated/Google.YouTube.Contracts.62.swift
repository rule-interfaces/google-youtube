extension Google.YouTube.Path {
    public struct CommentThreads: Sendable {
        let contract: Google.YouTube.API
        public func get(
            part: [String],
            allThreadsRelatedToChannelId: String? = nil,
            channelId: String? = nil,
            id: [String]? = nil,
            maxResults: Int64? = nil,
            moderationStatus: Google.YouTube.API.CommentThreads.Request.GetQuery.ModerationStatus? = nil,
            order: Google.YouTube.API.CommentThreads.Request.GetQuery.Order? = nil,
            pageToken: String? = nil,
            searchTerms: String? = nil,
            textFormat: Google.YouTube.API.CommentThreads.Request.GetQuery.TextFormat? = nil,
            videoId: String? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.CommentThreadListResponse {
            try await self.contract.commentThreads.get(
                Google.YouTube.API.CommentThreads.Request.GetQuery(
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
                    videoId: videoId
                )
            )
        }
        public func create(
            _ query: Google.YouTube.API.CommentThreads.Request.CreateQuery,
            _ request: Google.YouTube.API.CommentThreads.Request.Create
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.CommentThread { try await self.contract.commentThreads.create(query, request) }
    }
}
