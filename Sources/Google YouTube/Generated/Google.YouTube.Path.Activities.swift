extension Google.YouTube.Path {
    public struct Activities: Sendable {
        let contract: Google.YouTube.API
        public func get(
            part: [String],
            home: Bool? = nil,
            mine: Bool? = nil,
            publishedBefore: String? = nil,
            publishedAfter: String? = nil,
            regionCode: String? = nil,
            pageToken: String? = nil,
            maxResults: Int64? = nil,
            channelId: String? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.ActivityListResponse {
            try await self.contract.activities.get(
                Google.YouTube.API.Activities.Request.GetQuery(
                    part: part,
                    home: home,
                    mine: mine,
                    publishedBefore: publishedBefore,
                    publishedAfter: publishedAfter,
                    regionCode: regionCode,
                    pageToken: pageToken,
                    maxResults: maxResults,
                    channelId: channelId
                )
            )
        }
    }
}
