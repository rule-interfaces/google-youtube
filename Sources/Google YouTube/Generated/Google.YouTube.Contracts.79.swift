public import Byte

extension Google.YouTube.Path {
    public struct Thumbnails: Sendable {
        let contract: Google.YouTube.API
        public var set: Google.YouTube.Path.Thumbnails.Set { .init(contract: contract) }

        public struct Set: Sendable {
            let contract: Google.YouTube.API
            public var upload: Google.YouTube.Path.Thumbnails.Set.Upload { .init(contract: contract) }
            public func create(videoId: String, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.ThumbnailSetResponse {
                try await self.contract.thumbnails.set.create(Google.YouTube.API.Thumbnails.Set.Request.CreateQuery(videoId: videoId, onBehalfOfContentOwner: onBehalfOfContentOwner))
            }

            public struct Upload: Sendable {
                let contract: Google.YouTube.API
                public func create(_ query: Google.YouTube.API.Thumbnails.Set.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.ThumbnailSetResponse
                { try await self.contract.thumbnails.set.upload.create(query, request) }
            }
        }
    }
}
