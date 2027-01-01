public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoFileDetailsAudioStream: Hashable, Sendable, JSON.Coded {
        @Named("bitrateBps")
        public var bitrateBps: Coder::Coder.Text<UInt64>?
        @Named("channelCount")
        public var channelCount: UInt32?
        public var codec: String?
        public var vendor: String?

        public init(bitrateBps: Coder::Coder.Text<UInt64>? = nil, channelCount: UInt32? = nil, codec: String? = nil, vendor: String? = nil) {
            self.bitrateBps = bitrateBps
            self.channelCount = channelCount
            self.codec = codec
            self.vendor = vendor
        }
    }
}
