extension Google.YouTube.Path {
    public struct MembershipsLevels: Sendable {
        let contract: Google.YouTube.API
        public func get(part: [String]) async throws(Google.YouTube.Failure) -> Google.YouTube.MembershipsLevelListResponse {
            try await self.contract.membershipsLevels.get(Google.YouTube.API.MembershipsLevels.Request.GetQuery(part: part))
        }
    }
}
