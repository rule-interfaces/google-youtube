extension Google.YouTube.Path {
    public struct I18nLanguages: Sendable {
        let contract: Google.YouTube.API
        public func get(part: [String], hl: String? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.I18nLanguageListResponse {
            try await self.contract.i18nLanguages.get(Google.YouTube.API.I18nLanguages.Request.GetQuery(part: part, hl: hl))
        }
    }
}
