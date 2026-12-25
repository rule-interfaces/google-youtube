extension Google.YouTube.Path {
    public struct Activities: Sendable {
        let contract: Google.YouTube.API
        public func get(
            part: [String],
            channelId: String? = nil,
            home: Bool? = nil,
            maxResults: Int64? = nil,
            mine: Bool? = nil,
            pageToken: String? = nil,
            publishedAfter: String? = nil,
            publishedBefore: String? = nil,
            regionCode: String? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.ActivityListResponse {
            try await self.contract.activities.get(
                Google.YouTube.API.Activities.Request.GetQuery(
                    part: part,
                    channelId: channelId,
                    home: home,
                    maxResults: maxResults,
                    mine: mine,
                    pageToken: pageToken,
                    publishedAfter: publishedAfter,
                    publishedBefore: publishedBefore,
                    regionCode: regionCode
                )
            )
        }
    }
}
