public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct Watermarks: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var watermarks: Google.YouTube.Path.Watermarks { .init(contract: contract) }
}
