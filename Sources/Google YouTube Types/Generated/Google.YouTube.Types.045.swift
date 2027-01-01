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

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelLocalization: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var title: String?

        public init(description: String? = nil, title: String? = nil) {
            self.description = description
            self.title = title
        }
    }
}
