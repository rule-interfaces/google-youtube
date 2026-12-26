public import Byte
public import Google_YouTube_Types

extension Google.YouTube.Path.Videos {
    public struct Upload: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Videos {
    public var upload: Google.YouTube.Path.Videos.Upload { .init(contract: contract) }
}

extension Google.YouTube.Path.Videos.Upload {
    public func create(_ query: GoogleYouTubeContracts.API.Videos.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.Video {
        try await self.contract.videos.upload.create(query, request)
    }
}
