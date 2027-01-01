import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvideoBranding: Hashable, Sendable, JSON.Coded {
        public var timing: Google.YouTube.InvideoTiming
        @Named("imageBytes")
        public var imageBytes: IETF.RFC.`4648`.Base64.Bytes?
        @Named("imageUrl")
        public var imageUrl: String?
        public var position: Google.YouTube.InvideoPosition?
        @Named("targetChannelId")
        public var targetChannelId: String?

        public init(
            timing: Google.YouTube.InvideoTiming,
            imageBytes: IETF.RFC.`4648`.Base64.Bytes? = nil,
            imageUrl: String? = nil,
            position: Google.YouTube.InvideoPosition? = nil,
            targetChannelId: String? = nil
        ) {
            self.timing = timing
            self.imageBytes = imageBytes
            self.imageUrl = imageUrl
            self.position = position
            self.targetChannelId = targetChannelId
        }
    }
}
