import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoFileDetailsVideoStream: Hashable, Sendable, JSON.Coded {
        public var codec: String?
        public var vendor: String?
        public var rotation: Google.YouTube.VideoFileDetailsVideoStream.Rotation?
        @Named("frameRateFps")
        public var frameRateFps: Double?
        @Named("heightPixels")
        public var heightPixels: Int64?
        @Named("widthPixels")
        public var widthPixels: Int64?
        @Named("aspectRatio")
        public var aspectRatio: Double?
        @Named("bitrateBps")
        public var bitrateBps: String?

        public init(
            codec: String? = nil,
            vendor: String? = nil,
            rotation: Google.YouTube.VideoFileDetailsVideoStream.Rotation? = nil,
            frameRateFps: Double? = nil,
            heightPixels: Int64? = nil,
            widthPixels: Int64? = nil,
            aspectRatio: Double? = nil,
            bitrateBps: String? = nil
        ) {
            self.codec = codec
            self.vendor = vendor
            self.rotation = rotation
            self.frameRateFps = frameRateFps
            self.heightPixels = heightPixels
            self.widthPixels = widthPixels
            self.aspectRatio = aspectRatio
            self.bitrateBps = bitrateBps
        }
    }
}

extension Google.YouTube.VideoFileDetailsVideoStream {
    public enum Rotation: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case clockwise
        case upsideDown
        case counterClockwise
        case other
        case otherValue(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "clockwise": .clockwise
                case "upsideDown": .upsideDown
                case "counterClockwise": .counterClockwise
                case "other": .other
                default: .otherValue(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .clockwise: "clockwise"
            case .upsideDown: "upsideDown"
            case .counterClockwise: "counterClockwise"
            case .other: "other"
            case .otherValue(let value): value
            }
        }
    }
}
