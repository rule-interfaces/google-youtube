public import Byte
public import Google_YouTube_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Google.YouTube.Path.Watermarks.Set {
    public struct Upload: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Watermarks.Set {
    public var upload: Google.YouTube.Path.Watermarks.Set.Upload { .init(contract: contract) }
}

extension Google.YouTube.Path.Watermarks.Set.Upload {
    public func multipart(
        _ query: GoogleYouTubeContracts.API.Watermarks.Set.Upload.Request.MultipartQuery,
        _ request: HTTP.Body.Multipart.Related<Google.YouTube.InvideoBranding>
    ) async throws(Google.YouTube.Failure) {
        try await self.contract.watermarks.set.upload.multipart(query, request)
    }

    public func create(_ query: GoogleYouTubeContracts.API.Watermarks.Set.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) {
        try await self.contract.watermarks.set.upload.create(query, request)
    }
}
