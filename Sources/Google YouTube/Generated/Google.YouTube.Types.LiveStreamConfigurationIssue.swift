public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveStreamConfigurationIssue: Hashable, Sendable, JSON.Coded {
        public var type: Google.YouTube.LiveStreamConfigurationIssue.TypeValue?
        public var description: String?
        public var reason: String?
        public var severity: Google.YouTube.LiveStreamConfigurationIssue.Severity?

        public init(
            type: Google.YouTube.LiveStreamConfigurationIssue.TypeValue? = nil,
            description: String? = nil,
            reason: String? = nil,
            severity: Google.YouTube.LiveStreamConfigurationIssue.Severity? = nil
        ) {
            self.type = type
            self.description = description
            self.reason = reason
            self.severity = severity
        }
    }
}

extension Google.YouTube.LiveStreamConfigurationIssue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case gopSizeOver
        case gopSizeLong
        case gopSizeShort
        case openGop
        case badContainer
        case audioBitrateHigh
        case audioBitrateLow
        case audioSampleRate
        case bitrateHigh
        case bitrateLow
        case audioCodec
        case videoCodec
        case noAudioStream
        case noVideoStream
        case multipleVideoStreams
        case multipleAudioStreams
        case audioTooManyChannels
        case interlacedVideo
        case frameRateHigh
        case resolutionMismatch
        case videoCodecMismatch
        case videoInterlaceMismatch
        case videoProfileMismatch
        case videoBitrateMismatch
        case framerateMismatch
        case gopMismatch
        case audioSampleRateMismatch
        case audioStereoMismatch
        case audioCodecMismatch
        case audioBitrateMismatch
        case videoResolutionSuboptimal
        case videoResolutionUnsupported
        case videoIngestionStarved
        case videoIngestionFasterThanRealtime
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "gopSizeOver": .gopSizeOver
                case "gopSizeLong": .gopSizeLong
                case "gopSizeShort": .gopSizeShort
                case "openGop": .openGop
                case "badContainer": .badContainer
                case "audioBitrateHigh": .audioBitrateHigh
                case "audioBitrateLow": .audioBitrateLow
                case "audioSampleRate": .audioSampleRate
                case "bitrateHigh": .bitrateHigh
                case "bitrateLow": .bitrateLow
                case "audioCodec": .audioCodec
                case "videoCodec": .videoCodec
                case "noAudioStream": .noAudioStream
                case "noVideoStream": .noVideoStream
                case "multipleVideoStreams": .multipleVideoStreams
                case "multipleAudioStreams": .multipleAudioStreams
                case "audioTooManyChannels": .audioTooManyChannels
                case "interlacedVideo": .interlacedVideo
                case "frameRateHigh": .frameRateHigh
                case "resolutionMismatch": .resolutionMismatch
                case "videoCodecMismatch": .videoCodecMismatch
                case "videoInterlaceMismatch": .videoInterlaceMismatch
                case "videoProfileMismatch": .videoProfileMismatch
                case "videoBitrateMismatch": .videoBitrateMismatch
                case "framerateMismatch": .framerateMismatch
                case "gopMismatch": .gopMismatch
                case "audioSampleRateMismatch": .audioSampleRateMismatch
                case "audioStereoMismatch": .audioStereoMismatch
                case "audioCodecMismatch": .audioCodecMismatch
                case "audioBitrateMismatch": .audioBitrateMismatch
                case "videoResolutionSuboptimal": .videoResolutionSuboptimal
                case "videoResolutionUnsupported": .videoResolutionUnsupported
                case "videoIngestionStarved": .videoIngestionStarved
                case "videoIngestionFasterThanRealtime": .videoIngestionFasterThanRealtime
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .gopSizeOver: "gopSizeOver"
            case .gopSizeLong: "gopSizeLong"
            case .gopSizeShort: "gopSizeShort"
            case .openGop: "openGop"
            case .badContainer: "badContainer"
            case .audioBitrateHigh: "audioBitrateHigh"
            case .audioBitrateLow: "audioBitrateLow"
            case .audioSampleRate: "audioSampleRate"
            case .bitrateHigh: "bitrateHigh"
            case .bitrateLow: "bitrateLow"
            case .audioCodec: "audioCodec"
            case .videoCodec: "videoCodec"
            case .noAudioStream: "noAudioStream"
            case .noVideoStream: "noVideoStream"
            case .multipleVideoStreams: "multipleVideoStreams"
            case .multipleAudioStreams: "multipleAudioStreams"
            case .audioTooManyChannels: "audioTooManyChannels"
            case .interlacedVideo: "interlacedVideo"
            case .frameRateHigh: "frameRateHigh"
            case .resolutionMismatch: "resolutionMismatch"
            case .videoCodecMismatch: "videoCodecMismatch"
            case .videoInterlaceMismatch: "videoInterlaceMismatch"
            case .videoProfileMismatch: "videoProfileMismatch"
            case .videoBitrateMismatch: "videoBitrateMismatch"
            case .framerateMismatch: "framerateMismatch"
            case .gopMismatch: "gopMismatch"
            case .audioSampleRateMismatch: "audioSampleRateMismatch"
            case .audioStereoMismatch: "audioStereoMismatch"
            case .audioCodecMismatch: "audioCodecMismatch"
            case .audioBitrateMismatch: "audioBitrateMismatch"
            case .videoResolutionSuboptimal: "videoResolutionSuboptimal"
            case .videoResolutionUnsupported: "videoResolutionUnsupported"
            case .videoIngestionStarved: "videoIngestionStarved"
            case .videoIngestionFasterThanRealtime: "videoIngestionFasterThanRealtime"
            case .other(let value): value
            }
        }
    }
}

extension Google.YouTube.LiveStreamConfigurationIssue {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case info
        case warning
        case error
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "info": .info
                case "warning": .warning
                case "error": .error
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .info: "info"
            case .warning: "warning"
            case .error: "error"
            case .other(let value): value
            }
        }
    }
}
