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
        type: GoogleYouTubeContracts.API.ThirdPartyLinks.Request.ListQuery.TypeValue? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.ThirdPartyLinkListResponse {
        try await self.contract.thirdPartyLinks.list(
            GoogleYouTubeContracts.API.ThirdPartyLinks.Request.ListQuery(part: part, externalChannelId: externalChannelId, linkingToken: linkingToken, type: type, fields: fields)
        )
    }

    public func create(
        part: [String],
        externalChannelId: String? = nil,
        fields: String? = nil,
        etag: String? = nil,
        kind: String? = nil,
        linkingToken: String? = nil,
        snippet: Google.YouTube.ThirdPartyLinkSnippet? = nil,
        status: Google.YouTube.ThirdPartyLinkStatus? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.ThirdPartyLink {
        try await self.contract.thirdPartyLinks.create(
            GoogleYouTubeContracts.API.ThirdPartyLinks.Request.CreateQuery(part: part, externalChannelId: externalChannelId, fields: fields),
            GoogleYouTubeContracts.API.ThirdPartyLinks.Request.Create(etag: etag, kind: kind, linkingToken: linkingToken, snippet: snippet, status: status)
        )
    }

    public func replace(
        part: [String],
        externalChannelId: String? = nil,
        fields: String? = nil,
        etag: String? = nil,
        kind: String? = nil,
        linkingToken: String? = nil,
        snippet: Google.YouTube.ThirdPartyLinkSnippet? = nil,
        status: Google.YouTube.ThirdPartyLinkStatus? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.ThirdPartyLink {
        try await self.contract.thirdPartyLinks.replace(
            GoogleYouTubeContracts.API.ThirdPartyLinks.Request.ReplaceQuery(part: part, externalChannelId: externalChannelId, fields: fields),
            GoogleYouTubeContracts.API.ThirdPartyLinks.Request.Replace(etag: etag, kind: kind, linkingToken: linkingToken, snippet: snippet, status: status)
        )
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
