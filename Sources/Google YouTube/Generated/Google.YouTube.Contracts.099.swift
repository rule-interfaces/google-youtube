public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct Videos: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var videos: Google.YouTube.Path.Videos { .init(contract: contract) }
}

extension Google.YouTube.Path.Videos {
    public func batchGetStats(id: [String]? = nil, onBehalfOfContentOwner: String? = nil, part: [String]? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.BatchGetStatsResponse {
        try await self.contract.videos.batchGetStats(GoogleYouTubeContracts.API.Videos.Request.BatchGetStatsQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner, part: part))
    }

    public func list(
        part: [String],
        chart: GoogleYouTubeContracts.API.Videos.Request.ListQuery.Chart? = nil,
        hl: String? = nil,
        id: [String]? = nil,
        locale: String? = nil,
        maxHeight: Int32? = nil,
        maxResults: UInt32? = nil,
        maxWidth: Int32? = nil,
        myRating: GoogleYouTubeContracts.API.Videos.Request.ListQuery.MyRating? = nil,
        onBehalfOfContentOwner: String? = nil,
        pageToken: String? = nil,
        regionCode: String? = nil,
        videoCategoryId: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoListResponse {
        try await self.contract.videos.list(
            GoogleYouTubeContracts.API.Videos.Request.ListQuery(
                part: part,
                chart: chart,
                hl: hl,
                id: id,
                locale: locale,
                maxHeight: maxHeight,
                maxResults: maxResults,
                maxWidth: maxWidth,
                myRating: myRating,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                pageToken: pageToken,
                regionCode: regionCode,
                videoCategoryId: videoCategoryId
            )
        )
    }

    public func create(
        _ query: GoogleYouTubeContracts.API.Videos.Request.CreateQuery,
        _ request: GoogleYouTubeContracts.API.Videos.Request.Create
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Video {
        try await self.contract.videos.create(query, request)
    }

    public func replace(
        _ query: GoogleYouTubeContracts.API.Videos.Request.ReplaceQuery,
        _ request: GoogleYouTubeContracts.API.Videos.Request.Replace
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Video {
        try await self.contract.videos.replace(query, request)
    }

    public func delete(id: String, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) {
        try await self.contract.videos.delete(GoogleYouTubeContracts.API.Videos.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner))
    }
}
