import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptionSnippet: Hashable, Sendable, JSON.Coded {
        @Named("isLarge")
        public var isLarge: Bool?
        @Named("trackKind")
        public var trackKind: Google.YouTube.CaptionSnippet.TrackKind?
        public var language: String?
        @Named("isAutoSynced")
        public var isAutoSynced: Bool?
        @Named("isEasyReader")
        public var isEasyReader: Bool?
        @Named("audioTrackType")
        public var audioTrackType: Google.YouTube.CaptionSnippet.AudioTrackType?
        @Named("videoId")
        public var videoId: String?
        public var status: Google.YouTube.CaptionSnippet.Status?
        @Named("lastUpdated")
        public var lastUpdated: String?
        @Named("isDraft")
        public var isDraft: Bool?
        @Named("failureReason")
        public var failureReason: Google.YouTube.CaptionSnippet.FailureReason?
        @Named("isCC")
        public var isCC: Bool?
        public var name: String?

        public init(
            isLarge: Bool? = nil,
            trackKind: Google.YouTube.CaptionSnippet.TrackKind? = nil,
            language: String? = nil,
            isAutoSynced: Bool? = nil,
            isEasyReader: Bool? = nil,
            audioTrackType: Google.YouTube.CaptionSnippet.AudioTrackType? = nil,
            videoId: String? = nil,
            status: Google.YouTube.CaptionSnippet.Status? = nil,
            lastUpdated: String? = nil,
            isDraft: Bool? = nil,
            failureReason: Google.YouTube.CaptionSnippet.FailureReason? = nil,
            isCC: Bool? = nil,
            name: String? = nil
        ) {
            self.isLarge = isLarge
            self.trackKind = trackKind
            self.language = language
            self.isAutoSynced = isAutoSynced
            self.isEasyReader = isEasyReader
            self.audioTrackType = audioTrackType
            self.videoId = videoId
            self.status = status
            self.lastUpdated = lastUpdated
            self.isDraft = isDraft
            self.failureReason = failureReason
            self.isCC = isCC
            self.name = name
        }
    }
}

extension Google.YouTube.CaptionSnippet {
    public enum TrackKind: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case standard
        case aSR
        case forced
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "standard": .standard
                case "ASR": .aSR
                case "forced": .forced
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .standard: "standard"
            case .aSR: "ASR"
            case .forced: "forced"
            case .other(let value): value
            }
        }
    }
}

extension Google.YouTube.CaptionSnippet {
    public enum AudioTrackType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case unknown
        case primary
        case commentary
        case descriptive
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "unknown": .unknown
                case "primary": .primary
                case "commentary": .commentary
                case "descriptive": .descriptive
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .unknown: "unknown"
            case .primary: "primary"
            case .commentary: "commentary"
            case .descriptive: "descriptive"
            case .other(let value): value
            }
        }
    }
}

extension Google.YouTube.CaptionSnippet {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case serving
        case syncing
        case failed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "serving": .serving
                case "syncing": .syncing
                case "failed": .failed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .serving: "serving"
            case .syncing: "syncing"
            case .failed: "failed"
            case .other(let value): value
            }
        }
    }
}

extension Google.YouTube.CaptionSnippet {
    public enum FailureReason: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case unknownFormat
        case unsupportedFormat
        case processingFailed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "unknownFormat": .unknownFormat
                case "unsupportedFormat": .unsupportedFormat
                case "processingFailed": .processingFailed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .unknownFormat: "unknownFormat"
            case .unsupportedFormat: "unsupportedFormat"
            case .processingFailed: "processingFailed"
            case .other(let value): value
            }
        }
    }
}
