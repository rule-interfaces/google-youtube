public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct Members: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var members: Google.YouTube.Path.Members { .init(contract: contract) }
}

extension Google.YouTube.Path.Members {
    public func list(
        part: [String],
        filterByMemberChannelId: String? = nil,
        hasAccessToLevel: String? = nil,
        maxResults: UInt32? = nil,
        mode: GoogleYouTubeContracts.API.Members.Request.ListQuery.Mode? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.MemberListResponse {
        try await self.contract.members.list(
            GoogleYouTubeContracts.API.Members.Request.ListQuery(
                part: part,
                filterByMemberChannelId: filterByMemberChannelId,
                hasAccessToLevel: hasAccessToLevel,
                maxResults: maxResults,
                mode: mode,
                pageToken: pageToken,
                fields: fields
            )
        )
    }
}
