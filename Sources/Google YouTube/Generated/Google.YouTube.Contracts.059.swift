public import Byte
public import Google_YouTube_Types

extension Google.YouTube.Path.Captions {
    public struct Item: Sendable {
        package let contract: GoogleYouTubeContracts.API
        package let id: String
    }
}

extension Google.YouTube.Path.Captions {
    public func callAsFunction(_ id: String) -> Google.YouTube.Path.Captions.Item { .init(contract: contract, id: id) }
}

extension Google.YouTube.Path.Captions.Item {
    public func get(onBehalfOf: String? = nil, onBehalfOfContentOwner: String? = nil, tfmt: String? = nil, tlang: String? = nil) async throws(Google.YouTube.Failure) -> [Byte] {
        try await self.contract.captions.get(
            id: self.id,
            GoogleYouTubeContracts.API.Captions.Request.GetQuery(onBehalfOf: onBehalfOf, onBehalfOfContentOwner: onBehalfOfContentOwner, tfmt: tfmt, tlang: tlang)
        )
    }
}
