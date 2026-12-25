extension Google.YouTube.Path {
    public struct CommentThreads: Sendable {
        let contract: Google.YouTube.API
        public func get(
            part: [String],
            videoId: String? = nil,
            allThreadsRelatedToChannelId: String? = nil,
            id: [String]? = nil,
            pageToken: String? = nil,
            channelId: String? = nil,
            maxResults: Int64? = nil,
            searchTerms: String? = nil,
            textFormat: Google.YouTube.API.CommentThreads.Request.GetQuery.TextFormat? = nil,
            order: Google.YouTube.API.CommentThreads.Request.GetQuery.Order? = nil,
            moderationStatus: Google.YouTube.API.CommentThreads.Request.GetQuery.ModerationStatus? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.CommentThreadListResponse {
            try await self.contract.commentThreads.get(
                Google.YouTube.API.CommentThreads.Request.GetQuery(
                    part: part,
                    videoId: videoId,
                    allThreadsRelatedToChannelId: allThreadsRelatedToChannelId,
                    id: id,
                    pageToken: pageToken,
                    channelId: channelId,
                    maxResults: maxResults,
                    searchTerms: searchTerms,
                    textFormat: textFormat,
                    order: order,
                    moderationStatus: moderationStatus
                )
            )
        }
        public func create(
            _ query: Google.YouTube.API.CommentThreads.Request.CreateQuery,
            _ request: Google.YouTube.API.CommentThreads.Request.Create
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.CommentThread { try await self.contract.commentThreads.create(query, request) }
    }
}
