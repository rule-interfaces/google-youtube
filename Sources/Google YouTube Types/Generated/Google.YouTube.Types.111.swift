public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvideoTiming: Hashable, Sendable, JSON.Coded {
        @Named("durationMs")
        public var durationMs: Coder::Coder.Text<UInt64>?
        @Named("offsetMs")
        public var offsetMs: Coder::Coder.Text<UInt64>?
        public var type: Google.YouTube.InvideoTiming.TypeValue?

        public init(durationMs: Coder::Coder.Text<UInt64>? = nil, offsetMs: Coder::Coder.Text<UInt64>? = nil, type: Google.YouTube.InvideoTiming.TypeValue? = nil) {
            self.durationMs = durationMs
            self.offsetMs = offsetMs
            self.type = type
        }
    }
}

extension Google.YouTube.InvideoTiming.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "offsetFromStart": .offsetFromStart
            case "offsetFromEnd": .offsetFromEnd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .offsetFromStart: "offsetFromStart"
        case .offsetFromEnd: "offsetFromEnd"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.InvideoTiming {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case offsetFromStart
        case offsetFromEnd
        case other(String)
    }
}
