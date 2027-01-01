public import Coder
public import Google_YouTube_Types
public import JSON

extension Google.YouTube.Path {
    public struct Tests: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var tests: Google.YouTube.Path.Tests { .init(contract: contract) }
}

extension Google.YouTube.Path.Tests {
    public func create(
        part: [String],
        externalChannelId: String? = nil,
        onBehalfOfContentOwnerChannel: String? = nil,
        fields: String? = nil,
        etag: String? = nil,
        featuredPart: Bool? = nil,
        gaia: Coder::Coder.Text<Int64>? = nil,
        id: String? = nil,
        snippet: JSON? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.TestItem {
        try await self.contract.tests.create(
            GoogleYouTubeContracts.API.Tests.Request.CreateQuery(part: part, externalChannelId: externalChannelId, onBehalfOfContentOwnerChannel: onBehalfOfContentOwnerChannel, fields: fields),
            GoogleYouTubeContracts.API.Tests.Request.Create(etag: etag, featuredPart: featuredPart, gaia: gaia, id: id, snippet: snippet)
        )
    }
}
