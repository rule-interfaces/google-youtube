public import Byte
public import Google_YouTube_Types

extension Google.YouTube.Path.Watermarks.Set {
    public struct Upload: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Watermarks.Set {
    public var upload: Google.YouTube.Path.Watermarks.Set.Upload { .init(contract: contract) }
}

extension Google.YouTube.Path.Watermarks.Set.Upload {
    public func create(_ query: GoogleYouTubeContracts.API.Watermarks.Set.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) {
        try await self.contract.watermarks.set.upload.create(query, request)
    }
}
