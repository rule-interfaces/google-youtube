import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptionSnippet: Hashable, Sendable, JSON.Coded {
        @Named("audioTrackType")
        public var audioTrackType: Google.YouTube.CaptionSnippet.AudioTrackType?
        @Named("failureReason")
        public var failureReason: Google.YouTube.CaptionSnippet.FailureReason?
        @Named("isAutoSynced")
        public var isAutoSynced: Bool?
        @Named("isCC")
        public var isCC: Bool?
        @Named("isDraft")
        public var isDraft: Bool?
        @Named("isEasyReader")
        public var isEasyReader: Bool?
        @Named("isLarge")
        public var isLarge: Bool?
        public var language: String?
        @Named("lastUpdated")
        public var lastUpdated: String?
        public var name: String?
        public var status: Google.YouTube.CaptionSnippet.Status?
        @Named("trackKind")
        public var trackKind: Google.YouTube.CaptionSnippet.TrackKind?
        @Named("videoId")
        public var videoId: String?

        public init(
            audioTrackType: Google.YouTube.CaptionSnippet.AudioTrackType? = nil,
            failureReason: Google.YouTube.CaptionSnippet.FailureReason? = nil,
            isAutoSynced: Bool? = nil,
            isCC: Bool? = nil,
            isDraft: Bool? = nil,
            isEasyReader: Bool? = nil,
            isLarge: Bool? = nil,
            language: String? = nil,
            lastUpdated: String? = nil,
            name: String? = nil,
            status: Google.YouTube.CaptionSnippet.Status? = nil,
            trackKind: Google.YouTube.CaptionSnippet.TrackKind? = nil,
            videoId: String? = nil
        ) {
            self.audioTrackType = audioTrackType
            self.failureReason = failureReason
            self.isAutoSynced = isAutoSynced
            self.isCC = isCC
            self.isDraft = isDraft
            self.isEasyReader = isEasyReader
            self.isLarge = isLarge
            self.language = language
            self.lastUpdated = lastUpdated
            self.name = name
            self.status = status
            self.trackKind = trackKind
            self.videoId = videoId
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
