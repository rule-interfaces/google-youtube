public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelConversionPings: Hashable, Sendable, JSON.Coded {
        public var pings: [Google.YouTube.ChannelConversionPing]?

        public init(pings: [Google.YouTube.ChannelConversionPing]? = nil) {
            self.pings = pings
        }
    }
}
