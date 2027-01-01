public import Google_YouTube_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Google.YouTube.Path.Captions {
    public struct Upload: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Captions {
    public var upload: Google.YouTube.Path.Captions.Upload { .init(contract: contract) }
}

extension Google.YouTube.Path.Captions.Upload {
    public func multipart(
        _ query: GoogleYouTubeContracts.API.Captions.Upload.Request.MultipartQuery,
        _ request: HTTP.Body.Multipart.Related<Google.YouTube.Caption>
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption {
        try await self.contract.captions.upload.multipart(query, request)
    }

    public func multipartUpload(
        _ query: GoogleYouTubeContracts.API.Captions.Upload.Request.MultipartUploadQuery,
        _ request: HTTP.Body.Multipart.Related<Google.YouTube.Caption>
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption {
        try await self.contract.captions.upload.multipartUpload(query, request)
    }

    public func create(_ query: GoogleYouTubeContracts.API.Captions.Upload.Request.CreateQuery, _ request: HTTP.Body.Media) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption {
        try await self.contract.captions.upload.create(query, request)
    }

    public func replace(_ query: GoogleYouTubeContracts.API.Captions.Upload.Request.ReplaceQuery, _ request: HTTP.Body.Media) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption {
        try await self.contract.captions.upload.replace(query, request)
    }
}
