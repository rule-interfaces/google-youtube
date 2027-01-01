import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CdnSettings: Hashable, Sendable, JSON.Coded {
        public var format: String?
        @Named("frameRate")
        public var frameRate: Google.YouTube.CdnSettings.FrameRate?
        @Named("ingestionInfo")
        public var ingestionInfo: Google.YouTube.IngestionInfo?
        @Named("ingestionType")
        public var ingestionType: Google.YouTube.CdnSettings.IngestionType?
        public var resolution: Google.YouTube.CdnSettings.Resolution?

        public init(
            format: String? = nil,
            frameRate: Google.YouTube.CdnSettings.FrameRate? = nil,
            ingestionInfo: Google.YouTube.IngestionInfo? = nil,
            ingestionType: Google.YouTube.CdnSettings.IngestionType? = nil,
            resolution: Google.YouTube.CdnSettings.Resolution? = nil
        ) {
            self.format = format
            self.frameRate = frameRate
            self.ingestionInfo = ingestionInfo
            self.ingestionType = ingestionType
            self.resolution = resolution
        }
    }
}

extension Google.YouTube.CdnSettings.FrameRate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "30fps": ._30Fps
            case "60fps": ._60Fps
            case "variable": .variable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._30Fps: "30fps"
        case ._60Fps: "60fps"
        case .variable: "variable"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.CdnSettings.IngestionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rtmp": .rtmp
            case "dash": .dash
            case "webrtc": .webrtc
            case "hls": .hls
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rtmp: "rtmp"
        case .dash: "dash"
        case .webrtc: "webrtc"
        case .hls: "hls"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.CdnSettings.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "240p": ._240P
            case "360p": ._360P
            case "480p": ._480P
            case "720p": ._720P
            case "1080p": ._1080P
            case "1440p": ._1440P
            case "2160p": ._2160P
            case "variable": .variable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._240P: "240p"
        case ._360P: "360p"
        case ._480P: "480p"
        case ._720P: "720p"
        case ._1080P: "1080p"
        case ._1440P: "1440p"
        case ._2160P: "2160p"
        case .variable: "variable"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.CdnSettings {
    public enum FrameRate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _30Fps
        case _60Fps
        case variable
        case other(String)
    }
}

extension Google.YouTube.CdnSettings {
    public enum IngestionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rtmp
        case dash
        case webrtc
        case hls
        case other(String)
    }
}

extension Google.YouTube.CdnSettings {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _240P
        case _360P
        case _480P
        case _720P
        case _1080P
        case _1440P
        case _2160P
        case variable
        case other(String)
    }
}
