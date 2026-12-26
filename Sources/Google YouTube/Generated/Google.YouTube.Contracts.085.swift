public import Byte
public import Google_YouTube_Types

extension Google.YouTube.Path.PlaylistImages {
    public struct Upload: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.PlaylistImages {
    public var upload: Google.YouTube.Path.PlaylistImages.Upload { .init(contract: contract) }
}

extension Google.YouTube.Path.PlaylistImages.Upload {
    public func create(_ query: GoogleYouTubeContracts.API.PlaylistImages.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage {
        try await self.contract.playlistImages.upload.create(query, request)
    }

    public func replace(_ query: GoogleYouTubeContracts.API.PlaylistImages.Upload.Request.ReplaceQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage {
        try await self.contract.playlistImages.upload.replace(query, request)
    }
}
