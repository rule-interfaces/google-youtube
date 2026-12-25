public import Byte

extension Google.YouTube.Path {
    public struct Watermarks: Sendable {
        let contract: Google.YouTube.API
        public var set: Google.YouTube.Path.Watermarks.Set { .init(contract: contract) }
        public var unset: Google.YouTube.Path.Watermarks.Unset { .init(contract: contract) }

        public struct Set: Sendable {
            let contract: Google.YouTube.API
            public var upload: Google.YouTube.Path.Watermarks.Set.Upload { .init(contract: contract) }
            public func create(_ query: Google.YouTube.API.Watermarks.Set.Request.CreateQuery, _ request: Google.YouTube.API.Watermarks.Set.Request.Create) async throws(Google.YouTube.Failure) {
                try await self.contract.watermarks.set.create(query, request)
            }

            public struct Upload: Sendable {
                let contract: Google.YouTube.API
                public func create(_ query: Google.YouTube.API.Watermarks.Set.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) {
                    try await self.contract.watermarks.set.upload.create(query, request)
                }
            }
        }

        public struct Unset: Sendable {
            let contract: Google.YouTube.API
            public func create(channelId: String, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) {
                try await self.contract.watermarks.unset.create(Google.YouTube.API.Watermarks.Unset.Request.CreateQuery(channelId: channelId, onBehalfOfContentOwner: onBehalfOfContentOwner))
            }
        }
    }
}
