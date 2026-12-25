extension Google.YouTube.Path {
    public struct Comments: Sendable {
        let contract: Google.YouTube.API
        public var markAsSpam: Google.YouTube.Path.Comments.MarkAsSpam { .init(contract: contract) }
        public var setModerationStatus: Google.YouTube.Path.Comments.SetModerationStatus { .init(contract: contract) }
        public func get(
            part: [String],
            id: [String]? = nil,
            maxResults: Int64? = nil,
            pageToken: String? = nil,
            parentId: String? = nil,
            textFormat: Google.YouTube.API.Comments.Request.GetQuery.TextFormat? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.CommentListResponse {
            try await self.contract.comments.get(
                Google.YouTube.API.Comments.Request.GetQuery(part: part, id: id, maxResults: maxResults, pageToken: pageToken, parentId: parentId, textFormat: textFormat)
            )
        }
        public func create(
            _ query: Google.YouTube.API.Comments.Request.CreateQuery,
            _ request: Google.YouTube.API.Comments.Request.Create
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.Comment { try await self.contract.comments.create(query, request) }
        public func replace(
            _ query: Google.YouTube.API.Comments.Request.ReplaceQuery,
            _ request: Google.YouTube.API.Comments.Request.Replace
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.Comment { try await self.contract.comments.replace(query, request) }
        public func delete(id: String) async throws(Google.YouTube.Failure) { try await self.contract.comments.delete(Google.YouTube.API.Comments.Request.DeleteQuery(id: id)) }

        public struct MarkAsSpam: Sendable {
            let contract: Google.YouTube.API
            public func create(id: [String]) async throws(Google.YouTube.Failure) {
                try await self.contract.comments.markAsSpam.create(Google.YouTube.API.Comments.MarkAsSpam.Request.CreateQuery(id: id))
            }
        }

        public struct SetModerationStatus: Sendable {
            let contract: Google.YouTube.API
            public func create(
                id: [String],
                moderationStatus: Google.YouTube.API.Comments.SetModerationStatus.Request.CreateQuery.ModerationStatus,
                banAuthor: Bool? = nil
            ) async throws(Google.YouTube.Failure) {
                try await self.contract.comments.setModerationStatus.create(
                    Google.YouTube.API.Comments.SetModerationStatus.Request.CreateQuery(id: id, moderationStatus: moderationStatus, banAuthor: banAuthor)
                )
            }
        }
    }
}
