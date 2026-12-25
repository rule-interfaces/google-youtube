import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelConversionPing: Hashable, Sendable, JSON.Coded {
        @Named("conversionUrl")
        public var conversionUrl: String?
        public var context: Google.YouTube.ChannelConversionPing.Context?

        public init(conversionUrl: String? = nil, context: Google.YouTube.ChannelConversionPing.Context? = nil) {
            self.conversionUrl = conversionUrl
            self.context = context
        }
    }
}

extension Google.YouTube.ChannelConversionPing {
    public enum Context: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case subscribe
        case unsubscribe
        case cview
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "subscribe": .subscribe
                case "unsubscribe": .unsubscribe
                case "cview": .cview
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .subscribe: "subscribe"
            case .unsubscribe: "unsubscribe"
            case .cview: "cview"
            case .other(let value): value
            }
        }
    }
}
