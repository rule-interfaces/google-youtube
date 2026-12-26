public import Byte
public import Google_YouTube_Types

extension Google.YouTube.Path.Captions {
    public struct Upload: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Captions {
    public var upload: Google.YouTube.Path.Captions.Upload { .init(contract: contract) }
}

extension Google.YouTube.Path.Captions.Upload {
    public func create(_ query: GoogleYouTubeContracts.API.Captions.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption {
        try await self.contract.captions.upload.create(query, request)
    }

    public func replace(_ query: GoogleYouTubeContracts.API.Captions.Upload.Request.ReplaceQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption {
        try await self.contract.captions.upload.replace(query, request)
    }
}
