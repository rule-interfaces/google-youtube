public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoFileDetailsVideoStream: Hashable, Sendable, JSON.Coded {
        @Named("aspectRatio")
        public var aspectRatio: Double?
        @Named("bitrateBps")
        public var bitrateBps: Coder::Coder.Text<UInt64>?
        public var codec: String?
        @Named("frameRateFps")
        public var frameRateFps: Double?
        @Named("heightPixels")
        public var heightPixels: UInt32?
        public var rotation: Google.YouTube.VideoFileDetailsVideoStream.Rotation?
        public var vendor: String?
        @Named("widthPixels")
        public var widthPixels: UInt32?

        public init(
            aspectRatio: Double? = nil,
            bitrateBps: Coder::Coder.Text<UInt64>? = nil,
            codec: String? = nil,
            frameRateFps: Double? = nil,
            heightPixels: UInt32? = nil,
            rotation: Google.YouTube.VideoFileDetailsVideoStream.Rotation? = nil,
            vendor: String? = nil,
            widthPixels: UInt32? = nil
        ) {
            self.aspectRatio = aspectRatio
            self.bitrateBps = bitrateBps
            self.codec = codec
            self.frameRateFps = frameRateFps
            self.heightPixels = heightPixels
            self.rotation = rotation
            self.vendor = vendor
            self.widthPixels = widthPixels
        }
    }
}

extension Google.YouTube.VideoFileDetailsVideoStream.Rotation {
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

    public var rawValue: String { description }

    public var description: String {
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

extension Google.YouTube.VideoFileDetailsVideoStream {
    public enum Rotation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case clockwise
        case upsideDown
        case counterClockwise
        case other
        case otherValue(String)
    }
}
