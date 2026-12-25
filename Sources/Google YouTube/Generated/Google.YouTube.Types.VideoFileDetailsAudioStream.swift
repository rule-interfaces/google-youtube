import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoFileDetailsAudioStream: Hashable, Sendable, JSON.Coded {
        @Named("bitrateBps")
        public var bitrateBps: String?
        @Named("channelCount")
        public var channelCount: Int64?
        public var codec: String?
        public var vendor: String?

        public init(bitrateBps: String? = nil, channelCount: Int64? = nil, codec: String? = nil, vendor: String? = nil) {
            self.bitrateBps = bitrateBps
            self.channelCount = channelCount
            self.codec = codec
            self.vendor = vendor
        }
    }
}
