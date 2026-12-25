public import Byte

extension Google.YouTube.Path {
    public struct Captions: Sendable {
        let contract: Google.YouTube.API
        public var upload: Google.YouTube.Path.Captions.Upload { .init(contract: contract) }
        public func callAsFunction(_ id: String) -> Google.YouTube.Path.Captions.Item { .init(contract: contract, id: id) }
        public func get(
            part: [String],
            videoId: String,
            onBehalfOfContentOwner: String? = nil,
            id: [String]? = nil,
            onBehalfOf: String? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.CaptionListResponse {
            try await self.contract.captions.get(
                Google.YouTube.API.Captions.Request.GetQueryQuery(part: part, videoId: videoId, onBehalfOfContentOwner: onBehalfOfContentOwner, id: id, onBehalfOf: onBehalfOf)
            )
        }
        public func create(
            _ query: Google.YouTube.API.Captions.Request.CreateQuery,
            _ request: Google.YouTube.API.Captions.Request.Create
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption { try await self.contract.captions.create(query, request) }
        public func replace(
            _ query: Google.YouTube.API.Captions.Request.ReplaceQuery,
            _ request: Google.YouTube.API.Captions.Request.Replace
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption { try await self.contract.captions.replace(query, request) }
        public func delete(id: String, onBehalfOfContentOwner: String? = nil, onBehalfOf: String? = nil) async throws(Google.YouTube.Failure) {
            try await self.contract.captions.delete(Google.YouTube.API.Captions.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner, onBehalfOf: onBehalfOf))
        }

        public struct Upload: Sendable {
            let contract: Google.YouTube.API
            public func create(_ query: Google.YouTube.API.Captions.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption {
                try await self.contract.captions.upload.create(query, request)
            }
            public func replace(_ query: Google.YouTube.API.Captions.Upload.Request.ReplaceQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption {
                try await self.contract.captions.upload.replace(query, request)
            }
        }

        public struct Item: Sendable {
            let contract: Google.YouTube.API
            let id: String
            public func get(tlang: String? = nil, tfmt: String? = nil, onBehalfOf: String? = nil, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) -> [Byte] {
                try await self.contract.captions.get(
                    id: self.id,
                    Google.YouTube.API.Captions.Request.GetIdQuery(tlang: tlang, tfmt: tfmt, onBehalfOf: onBehalfOf, onBehalfOfContentOwner: onBehalfOfContentOwner)
                )
            }
        }
    }
}
