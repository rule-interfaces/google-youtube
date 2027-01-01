public import Coder
public import Google_YouTube_Types
public import IETF_RFC_3339

extension Google.YouTube.Path {
    public struct Activities: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var activities: Google.YouTube.Path.Activities { .init(contract: contract) }
}

extension Google.YouTube.Path.Activities {
    public func list(
        part: [String],
        channelId: String? = nil,
        home: Bool? = nil,
        maxResults: UInt32? = nil,
        mine: Bool? = nil,
        pageToken: String? = nil,
        publishedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        publishedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        regionCode: String? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.ActivityListResponse {
        try await self.contract.activities.list(
            GoogleYouTubeContracts.API.Activities.Request.ListQuery(
                part: part,
                channelId: channelId,
                home: home,
                maxResults: maxResults,
                mine: mine,
                pageToken: pageToken,
                publishedAfter: publishedAfter,
                publishedBefore: publishedBefore,
                regionCode: regionCode,
                fields: fields
            )
        )
    }
}
