public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct Resumable: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var resumable: Google.YouTube.Path.Resumable { .init(contract: contract) }
}
