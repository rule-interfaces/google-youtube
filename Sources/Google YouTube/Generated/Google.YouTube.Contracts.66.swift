extension Google.YouTube.Path {
    public struct LiveBroadcasts: Sendable {
        let contract: Google.YouTube.API
        public var bind: Google.YouTube.Path.LiveBroadcasts.Bind { .init(contract: contract) }
        public var cuepoint: Google.YouTube.Path.LiveBroadcasts.Cuepoint { .init(contract: contract) }
        public var transition: Google.YouTube.Path.LiveBroadcasts.Transition { .init(contract: contract) }
        public func get(
            part: [String],
            broadcastStatus: Google.YouTube.API.LiveBroadcasts.Request.GetQuery.BroadcastStatus? = nil,
            broadcastType: Google.YouTube.API.LiveBroadcasts.Request.GetQuery.BroadcastType? = nil,
            id: [String]? = nil,
            maxResults: Int64? = nil,
            mine: Bool? = nil,
            onBehalfOfContentOwner: String? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            pageToken: String? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcastListResponse {
            try await self.contract.liveBroadcasts.get(
                Google.YouTube.API.LiveBroadcasts.Request.GetQuery(
                    part: part,
                    broadcastStatus: broadcastStatus,
                    broadcastType: broadcastType,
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

        public struct Bind: Sendable {
            let contract: Google.YouTube.API
            public func create(
                id: String,
                part: [String],
                onBehalfOfContentOwner: String? = nil,
                onBehalfOfContentOwnerChannel: String? = nil,
                streamId: String? = nil
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcast {
                try await self.contract.liveBroadcasts.bind.create(
                    Google.YouTube.API.LiveBroadcasts.Bind.Request.CreateQuery(
                        id: id,
                        part: part,
                        onBehalfOfContentOwner: onBehalfOfContentOwner,
                        onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                        streamId: streamId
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

        public struct Transition: Sendable {
            let contract: Google.YouTube.API
            public func create(
                broadcastStatus: Google.YouTube.API.LiveBroadcasts.Transition.Request.CreateQuery.BroadcastStatus,
                id: String,
                part: [String],
                onBehalfOfContentOwner: String? = nil,
                onBehalfOfContentOwnerChannel: String? = nil
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcast {
                try await self.contract.liveBroadcasts.transition.create(
                    Google.YouTube.API.LiveBroadcasts.Transition.Request.CreateQuery(
                        broadcastStatus: broadcastStatus,
                        id: id,
                        part: part,
                        onBehalfOfContentOwner: onBehalfOfContentOwner,
                        onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel
                    )
                )
            }
        }
    }
}
