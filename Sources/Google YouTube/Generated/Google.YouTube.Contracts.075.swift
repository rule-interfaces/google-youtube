public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct LiveChat: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var liveChat: Google.YouTube.Path.LiveChat { .init(contract: contract) }
}
