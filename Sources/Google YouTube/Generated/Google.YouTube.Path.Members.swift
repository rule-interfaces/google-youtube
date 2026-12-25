extension Google.YouTube.Path {
    public struct Members: Sendable {
        let contract: Google.YouTube.API
        public func get(
            part: [String],
            maxResults: Int64? = nil,
            pageToken: String? = nil,
            mode: Google.YouTube.API.Members.Request.GetQuery.Mode? = nil,
            filterByMemberChannelId: String? = nil,
            hasAccessToLevel: String? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.MemberListResponse {
            try await self.contract.members.get(
                Google.YouTube.API.Members.Request.GetQuery(
                    part: part,
                    maxResults: maxResults,
                    pageToken: pageToken,
                    mode: mode,
                    filterByMemberChannelId: filterByMemberChannelId,
                    hasAccessToLevel: hasAccessToLevel
                )
            )
        }
    }
}
