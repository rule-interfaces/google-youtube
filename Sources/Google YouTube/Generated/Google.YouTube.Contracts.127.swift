public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct MembershipsLevels: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var membershipsLevels: Google.YouTube.Path.MembershipsLevels { .init(contract: contract) }
}

extension Google.YouTube.Path.MembershipsLevels {
    public func list(part: [String], fields: String? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.MembershipsLevelListResponse {
        try await self.contract.membershipsLevels.list(GoogleYouTubeContracts.API.MembershipsLevels.Request.ListQuery(part: part, fields: fields))
    }
}
