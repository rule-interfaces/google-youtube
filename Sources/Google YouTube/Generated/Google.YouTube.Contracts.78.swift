extension Google.YouTube.Path {
    public struct ThirdPartyLinks: Sendable {
        let contract: Google.YouTube.API
        public func get(
            part: [String],
            externalChannelId: String? = nil,
            linkingToken: String? = nil,
            type: Google.YouTube.API.ThirdPartyLinks.Request.GetQuery.TypeValue? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.ThirdPartyLinkListResponse {
            try await self.contract.thirdPartyLinks.get(Google.YouTube.API.ThirdPartyLinks.Request.GetQuery(part: part, externalChannelId: externalChannelId, linkingToken: linkingToken, type: type))
        }
        public func create(
            _ query: Google.YouTube.API.ThirdPartyLinks.Request.CreateQuery,
            _ request: Google.YouTube.API.ThirdPartyLinks.Request.Create
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.ThirdPartyLink { try await self.contract.thirdPartyLinks.create(query, request) }
        public func replace(
            _ query: Google.YouTube.API.ThirdPartyLinks.Request.ReplaceQuery,
            _ request: Google.YouTube.API.ThirdPartyLinks.Request.Replace
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.ThirdPartyLink { try await self.contract.thirdPartyLinks.replace(query, request) }
        public func delete(
            linkingToken: String,
            type: Google.YouTube.API.ThirdPartyLinks.Request.DeleteQuery.TypeValue,
            externalChannelId: String? = nil,
            part: [String]? = nil
        ) async throws(Google.YouTube.Failure) {
            try await self.contract.thirdPartyLinks.delete(
                Google.YouTube.API.ThirdPartyLinks.Request.DeleteQuery(linkingToken: linkingToken, type: type, externalChannelId: externalChannelId, part: part)
            )
        }
    }
}
