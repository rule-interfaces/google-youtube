extension Google.YouTube.Path {
    public struct LiveBroadcasts: Sendable {
        let contract: Google.YouTube.API
        public var transition: Google.YouTube.Path.LiveBroadcasts.Transition { .init(contract: contract) }
        public var cuepoint: Google.YouTube.Path.LiveBroadcasts.Cuepoint { .init(contract: contract) }
        public var bind: Google.YouTube.Path.LiveBroadcasts.Bind { .init(contract: contract) }
        public func get(
            part: [String],
            onBehalfOfContentOwnerChannel: String? = nil,
            id: [String]? = nil,
            onBehalfOfContentOwner: String? = nil,
            pageToken: String? = nil,
            maxResults: Int64? = nil,
            broadcastStatus: Google.YouTube.API.LiveBroadcasts.Request.GetQuery.BroadcastStatus? = nil,
            mine: Bool? = nil,
            broadcastType: Google.YouTube.API.LiveBroadcasts.Request.GetQuery.BroadcastType? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcastListResponse {
            try await self.contract.liveBroadcasts.get(
                Google.YouTube.API.LiveBroadcasts.Request.GetQuery(
                    part: part,
                    onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                    id: id,
                    onBehalfOfContentOwner: onBehalfOfContentOwner,
                    pageToken: pageToken,
                    maxResults: maxResults,
                    broadcastStatus: broadcastStatus,
                    mine: mine,
                    broadcastType: broadcastType
                )
            )
        }
        public func create(
            _ query: Google.YouTube.API.LiveBroadcasts.Request.CreateQuery,
            _ request: Google.YouTube.API.LiveBroadcasts.Request.Create
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcast { try await self.contract.liveBroadcasts.create(query, request) }
        public func replace(
            _ query: Google.YouTube.API.LiveBroadcasts.Request.ReplaceQuery,
            _ request: Google.YouTube.API.LiveBroadcasts.Request.Replace
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcast { try await self.contract.liveBroadcasts.replace(query, request) }
        public func delete(id: String, onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil) async throws(Google.YouTube.Failure) {
            try await self.contract.liveBroadcasts.delete(
                Google.YouTube.API.LiveBroadcasts.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner, onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel)
            )
        }

        public struct Transition: Sendable {
            let contract: Google.YouTube.API
            public func create(
                id: String,
                part: [String],
                broadcastStatus: Google.YouTube.API.LiveBroadcasts.Transition.Request.CreateQuery.BroadcastStatus,
                onBehalfOfContentOwner: String? = nil,
                onBehalfOfContentOwnerChannel: String? = nil
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcast {
                try await self.contract.liveBroadcasts.transition.create(
                    Google.YouTube.API.LiveBroadcasts.Transition.Request.CreateQuery(
                        id: id,
                        part: part,
                        broadcastStatus: broadcastStatus,
                        onBehalfOfContentOwner: onBehalfOfContentOwner,
                        onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel
                    )
                )
            }
        }

        public struct Cuepoint: Sendable {
            let contract: Google.YouTube.API
            public func create(
                _ query: Google.YouTube.API.LiveBroadcasts.Cuepoint.Request.CreateQuery,
                _ request: Google.YouTube.API.LiveBroadcasts.Cuepoint.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.Cuepoint { try await self.contract.liveBroadcasts.cuepoint.create(query, request) }
        }

        public struct Bind: Sendable {
            let contract: Google.YouTube.API
            public func create(
                id: String,
                part: [String],
                onBehalfOfContentOwner: String? = nil,
                streamId: String? = nil,
                onBehalfOfContentOwnerChannel: String? = nil
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcast {
                try await self.contract.liveBroadcasts.bind.create(
                    Google.YouTube.API.LiveBroadcasts.Bind.Request.CreateQuery(
                        id: id,
                        part: part,
                        onBehalfOfContentOwner: onBehalfOfContentOwner,
                        streamId: streamId,
                        onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel
                    )
                )
            }
        }
    }
}
