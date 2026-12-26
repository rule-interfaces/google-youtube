public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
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
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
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
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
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

extension Google.YouTube.CaptionSnippet.AudioTrackType {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .primary: "primary"
        case .commentary: "commentary"
        case .descriptive: "descriptive"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.CaptionSnippet.FailureReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknownFormat": .unknownFormat
            case "unsupportedFormat": .unsupportedFormat
            case "processingFailed": .processingFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknownFormat: "unknownFormat"
        case .unsupportedFormat: "unsupportedFormat"
        case .processingFailed: "processingFailed"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.CaptionSnippet.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "serving": .serving
            case "syncing": .syncing
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serving: "serving"
        case .syncing: "syncing"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.CaptionSnippet.TrackKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "ASR": .asr
            case "forced": .forced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .asr: "ASR"
        case .forced: "forced"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.CaptionSnippet {
    public enum AudioTrackType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case primary
        case commentary
        case descriptive
        case other(String)
    }
}

extension Google.YouTube.CaptionSnippet {
    public enum FailureReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknownFormat
        case unsupportedFormat
        case processingFailed
        case other(String)
    }
}

extension Google.YouTube.CaptionSnippet {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serving
        case syncing
        case failed
        case other(String)
    }
}

extension Google.YouTube.CaptionSnippet {
    public enum TrackKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case asr
        case forced
        case other(String)
    }
}
