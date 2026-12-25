import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvideoTiming: Hashable, Sendable, JSON.Coded {
        @Named("durationMs")
        public var durationMs: String?
        public var type: Google.YouTube.InvideoTiming.TypeValue?
        @Named("offsetMs")
        public var offsetMs: String?

        public init(durationMs: String? = nil, type: Google.YouTube.InvideoTiming.TypeValue? = nil, offsetMs: String? = nil) {
            self.durationMs = durationMs
            self.type = type
            self.offsetMs = offsetMs
        }
    }
}

extension Google.YouTube.InvideoTiming {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case offsetFromStart
        case offsetFromEnd
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "offsetFromStart": .offsetFromStart
                case "offsetFromEnd": .offsetFromEnd
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .offsetFromStart: "offsetFromStart"
            case .offsetFromEnd: "offsetFromEnd"
            case .other(let value): value
            }
        }
    }
}
