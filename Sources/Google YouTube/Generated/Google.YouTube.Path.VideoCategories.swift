extension Google.YouTube.Path {
    public struct VideoCategories: Sendable {
        let contract: Google.YouTube.API
        public func get(part: [String], regionCode: String? = nil, hl: String? = nil, id: [String]? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoCategoryListResponse {
            try await self.contract.videoCategories.get(Google.YouTube.API.VideoCategories.Request.GetQuery(part: part, regionCode: regionCode, hl: hl, id: id))
        }
    }
}
