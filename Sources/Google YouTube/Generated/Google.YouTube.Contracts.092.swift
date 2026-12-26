public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct ThirdPartyLinks: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var thirdPartyLinks: Google.YouTube.Path.ThirdPartyLinks { .init(contract: contract) }
}

extension Google.YouTube.Path.ThirdPartyLinks {
    public func list(
        part: [String],
        externalChannelId: String? = nil,
        linkingToken: String? = nil,
        type: GoogleYouTubeContracts.API.ThirdPartyLinks.Request.ListQuery.TypeValue? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.ThirdPartyLinkListResponse {
        try await self.contract.thirdPartyLinks.list(
            GoogleYouTubeContracts.API.ThirdPartyLinks.Request.ListQuery(part: part, externalChannelId: externalChannelId, linkingToken: linkingToken, type: type)
        )
    }

    public func create(
        _ query: GoogleYouTubeContracts.API.ThirdPartyLinks.Request.CreateQuery,
        _ request: GoogleYouTubeContracts.API.ThirdPartyLinks.Request.Create
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.ThirdPartyLink {
        try await self.contract.thirdPartyLinks.create(query, request)
    }

    public func replace(
        _ query: GoogleYouTubeContracts.API.ThirdPartyLinks.Request.ReplaceQuery,
        _ request: GoogleYouTubeContracts.API.ThirdPartyLinks.Request.Replace
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.ThirdPartyLink {
        try await self.contract.thirdPartyLinks.replace(query, request)
    }

    public func delete(
        linkingToken: String,
        type: GoogleYouTubeContracts.API.ThirdPartyLinks.Request.DeleteQuery.TypeValue,
        externalChannelId: String? = nil,
        part: [String]? = nil
    ) async throws(Google.YouTube.Failure) {
        try await self.contract.thirdPartyLinks.delete(
            GoogleYouTubeContracts.API.ThirdPartyLinks.Request.DeleteQuery(linkingToken: linkingToken, type: type, externalChannelId: externalChannelId, part: part)
        )
    }
}
