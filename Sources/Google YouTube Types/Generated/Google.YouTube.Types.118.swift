import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelConversionPing: Hashable, Sendable, JSON.Coded {
        public var context: Google.YouTube.ChannelConversionPing.Context?
        @Named("conversionUrl")
        public var conversionUrl: String?

        public init(context: Google.YouTube.ChannelConversionPing.Context? = nil, conversionUrl: String? = nil) {
            self.context = context
            self.conversionUrl = conversionUrl
        }
    }
}

extension Google.YouTube.ChannelConversionPing.Context {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "subscribe": .subscribe
            case "unsubscribe": .unsubscribe
            case "cview": .cview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subscribe: "subscribe"
        case .unsubscribe: "unsubscribe"
        case .cview: "cview"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ChannelConversionPing {
    public enum Context: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscribe
        case unsubscribe
        case cview
        case other(String)
    }
}
