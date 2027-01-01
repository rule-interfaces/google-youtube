public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct I18nRegions: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var i18nRegions: Google.YouTube.Path.I18nRegions { .init(contract: contract) }
}

extension Google.YouTube.Path.I18nRegions {
    public func list(part: [String], hl: String? = nil, fields: String? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.I18nRegionListResponse {
        try await self.contract.i18nRegions.list(GoogleYouTubeContracts.API.I18nRegions.Request.ListQuery(part: part, hl: hl, fields: fields))
    }
}
