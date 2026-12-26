public import Byte
public import Google_YouTube_Types

extension Google.YouTube.Path.Thumbnails.Set {
    public struct Upload: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Thumbnails.Set {
    public var upload: Google.YouTube.Path.Thumbnails.Set.Upload { .init(contract: contract) }
}

extension Google.YouTube.Path.Thumbnails.Set.Upload {
    public func create(_ query: GoogleYouTubeContracts.API.Thumbnails.Set.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.ThumbnailSetResponse {
        try await self.contract.thumbnails.set.upload.create(query, request)
    }
}
