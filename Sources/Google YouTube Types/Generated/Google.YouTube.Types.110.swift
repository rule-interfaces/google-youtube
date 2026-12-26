import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvideoPosition: Hashable, Sendable, JSON.Coded {
        @Named("cornerPosition")
        public var cornerPosition: Google.YouTube.InvideoPosition.CornerPosition?
        public var type: String?

        public init(cornerPosition: Google.YouTube.InvideoPosition.CornerPosition? = nil, type: String? = nil) {
            self.cornerPosition = cornerPosition
            self.type = type
        }
    }
}

extension Google.YouTube.InvideoPosition.CornerPosition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "topLeft": .topLeft
            case "topRight": .topRight
            case "bottomLeft": .bottomLeft
            case "bottomRight": .bottomRight
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .topLeft: "topLeft"
        case .topRight: "topRight"
        case .bottomLeft: "bottomLeft"
        case .bottomRight: "bottomRight"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.InvideoPosition {
    public enum CornerPosition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case topLeft
        case topRight
        case bottomLeft
        case bottomRight
        case other(String)
    }
}
