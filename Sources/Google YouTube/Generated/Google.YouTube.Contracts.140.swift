public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct VideoCategories: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var videoCategories: Google.YouTube.Path.VideoCategories { .init(contract: contract) }
}

extension Google.YouTube.Path.VideoCategories {
    public func list(
        part: [String],
        hl: String? = nil,
        id: [String]? = nil,
        regionCode: String? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoCategoryListResponse {
        try await self.contract.videoCategories.list(GoogleYouTubeContracts.API.VideoCategories.Request.ListQuery(part: part, hl: hl, id: id, regionCode: regionCode, fields: fields))
    }
}
