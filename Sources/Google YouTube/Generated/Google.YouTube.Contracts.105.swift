public import Google_YouTube_Types

extension Google.YouTube.Path.Resumable {
    public struct Watermarks: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Resumable {
    public var watermarks: Google.YouTube.Path.Resumable.Watermarks { .init(contract: contract) }
}
