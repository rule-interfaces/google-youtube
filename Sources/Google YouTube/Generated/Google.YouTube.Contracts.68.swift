extension Google.YouTube.Path {
    public struct LiveStreams: Sendable {
        let contract: Google.YouTube.API
        public func get(
            part: [String],
            id: [String]? = nil,
            maxResults: Int64? = nil,
            mine: Bool? = nil,
            onBehalfOfContentOwner: String? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            pageToken: String? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveStreamListResponse {
            try await self.contract.liveStreams.get(
                Google.YouTube.API.LiveStreams.Request.GetQuery(
                    part: part,
                    id: id,
                    maxResults: maxResults,
                    mine: mine,
                    onBehalfOfContentOwner: onBehalfOfContentOwner,
                    onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                    pageToken: pageToken
                )
            )
        }
        public func create(
            _ query: Google.YouTube.API.LiveStreams.Request.CreateQuery,
            _ request: Google.YouTube.API.LiveStreams.Request.Create
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveStream { try await self.contract.liveStreams.create(query, request) }
        public func replace(
            _ query: Google.YouTube.API.LiveStreams.Request.ReplaceQuery,
            _ request: Google.YouTube.API.LiveStreams.Request.Replace
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveStream { try await self.contract.liveStreams.replace(query, request) }
        public func delete(id: String, onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil) async throws(Google.YouTube.Failure) {
            try await self.contract.liveStreams.delete(
                Google.YouTube.API.LiveStreams.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner, onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel)
            )
        }
    }
}
