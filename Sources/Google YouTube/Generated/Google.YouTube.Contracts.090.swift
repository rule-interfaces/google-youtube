public import Google_YouTube_Types
public import IETF_RFC_4648

extension Google.YouTube.Path.Watermarks {
    public struct Set: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path.Watermarks {
    public var set: Google.YouTube.Path.Watermarks.Set { .init(contract: contract) }
}

extension Google.YouTube.Path.Watermarks.Set {
    public func create(
        channelId: String,
        timing: Google.YouTube.InvideoTiming,
        onBehalfOfContentOwner: String? = nil,
        imageBytes: IETF.RFC.`4648`.Base64.Bytes? = nil,
        imageUrl: String? = nil,
        position: Google.YouTube.InvideoPosition? = nil,
        targetChannelId: String? = nil
    ) async throws(Google.YouTube.Failure) {
        try await self.contract.watermarks.set.create(
            GoogleYouTubeContracts.API.Watermarks.Set.Request.CreateQuery(channelId: channelId, onBehalfOfContentOwner: onBehalfOfContentOwner),
            GoogleYouTubeContracts.API.Watermarks.Set.Request.Create(timing: timing, imageBytes: imageBytes, imageUrl: imageUrl, position: position, targetChannelId: targetChannelId)
        )
    }
}
