extension Google.YouTube.Path {
    public struct I18nRegions: Sendable {
        let contract: Google.YouTube.API
        public func get(part: [String], hl: String? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.I18nRegionListResponse {
            try await self.contract.i18nRegions.get(Google.YouTube.API.I18nRegions.Request.GetQuery(part: part, hl: hl))
        }
    }
}
