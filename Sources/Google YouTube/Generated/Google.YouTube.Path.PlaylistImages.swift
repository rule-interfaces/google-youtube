public import Byte

extension Google.YouTube.Path {
    public struct PlaylistImages: Sendable {
        let contract: Google.YouTube.API
        public var upload: Google.YouTube.Path.PlaylistImages.Upload { .init(contract: contract) }
        public func get(
            parent: String? = nil,
            part: [String]? = nil,
            onBehalfOfContentOwner: String? = nil,
            pageToken: String? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            maxResults: Int64? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImageListResponse {
            try await self.contract.playlistImages.get(
                Google.YouTube.API.PlaylistImages.Request.GetQuery(
                    parent: parent,
                    part: part,
                    onBehalfOfContentOwner: onBehalfOfContentOwner,
                    pageToken: pageToken,
                    onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel,
                    maxResults: maxResults
                )
            )
        }
        public func create(
            _ query: Google.YouTube.API.PlaylistImages.Request.CreateQuery,
            _ request: Google.YouTube.API.PlaylistImages.Request.Create
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage { try await self.contract.playlistImages.create(query, request) }
        public func replace(
            _ query: Google.YouTube.API.PlaylistImages.Request.ReplaceQuery,
            _ request: Google.YouTube.API.PlaylistImages.Request.Replace
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage { try await self.contract.playlistImages.replace(query, request) }
        public func delete(id: String? = nil, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) {
            try await self.contract.playlistImages.delete(Google.YouTube.API.PlaylistImages.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner))
        }

        public struct Upload: Sendable {
            let contract: Google.YouTube.API
            public func create(_ query: Google.YouTube.API.PlaylistImages.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage {
                try await self.contract.playlistImages.upload.create(query, request)
            }
            public func replace(_ query: Google.YouTube.API.PlaylistImages.Upload.Request.ReplaceQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage {
                try await self.contract.playlistImages.upload.replace(query, request)
            }
        }
    }
}
