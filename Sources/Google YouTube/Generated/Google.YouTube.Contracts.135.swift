public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct Thumbnails: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var thumbnails: Google.YouTube.Path.Thumbnails { .init(contract: contract) }
}
