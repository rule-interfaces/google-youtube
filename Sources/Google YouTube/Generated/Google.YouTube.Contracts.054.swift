public import Google_YouTube_Types

extension Google.YouTube {
    public struct Path: Sendable {
        package let contract: GoogleYouTubeContracts.API

        public init(_ api: GoogleYouTubeContracts.API) { contract = api }
    }
}
