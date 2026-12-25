extension Google.YouTube.Path {
    public struct VideoCategories: Sendable {
        let contract: Google.YouTube.API
        public func get(part: [String], hl: String? = nil, id: [String]? = nil, regionCode: String? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoCategoryListResponse {
            try await self.contract.videoCategories.get(Google.YouTube.API.VideoCategories.Request.GetQuery(part: part, hl: hl, id: id, regionCode: regionCode))
        }
    }
}
