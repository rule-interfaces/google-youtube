extension Google.YouTube.Path {
    public struct Members: Sendable {
        let contract: Google.YouTube.API
        public func get(
            part: [String],
            filterByMemberChannelId: String? = nil,
            hasAccessToLevel: String? = nil,
            maxResults: Int64? = nil,
            mode: Google.YouTube.API.Members.Request.GetQuery.Mode? = nil,
            pageToken: String? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.MemberListResponse {
            try await self.contract.members.get(
                Google.YouTube.API.Members.Request.GetQuery(
                    part: part,
                    filterByMemberChannelId: filterByMemberChannelId,
                    hasAccessToLevel: hasAccessToLevel,
                    maxResults: maxResults,
                    mode: mode,
                    pageToken: pageToken
                )
            )
        }
    }
}
