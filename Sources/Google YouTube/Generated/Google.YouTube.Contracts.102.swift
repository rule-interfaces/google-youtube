public import Google_YouTube_Types

extension Google.YouTube.Path.Resumable {
    public struct Thumbnails: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Resumable {
    public var thumbnails: Google.YouTube.Path.Resumable.Thumbnails { .init(contract: contract) }
}
