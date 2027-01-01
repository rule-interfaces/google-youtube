public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct I18nLanguages: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var i18nLanguages: Google.YouTube.Path.I18nLanguages { .init(contract: contract) }
}

extension Google.YouTube.Path.I18nLanguages {
    public func list(part: [String], hl: String? = nil, fields: String? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.I18nLanguageListResponse {
        try await self.contract.i18nLanguages.list(GoogleYouTubeContracts.API.I18nLanguages.Request.ListQuery(part: part, hl: hl, fields: fields))
    }
}
