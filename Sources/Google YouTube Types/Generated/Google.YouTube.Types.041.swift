import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveBroadcastStatus: Hashable, Sendable, JSON.Coded {
        @Named("lifeCycleStatus")
        public var lifeCycleStatus: Google.YouTube.LiveBroadcastStatus.LifeCycleStatus?
        @Named("liveBroadcastPriority")
        public var liveBroadcastPriority: Google.YouTube.LiveBroadcastStatus.LiveBroadcastPriority?
        @Named("madeForKids")
        public var madeForKids: Bool?
        @Named("privacyStatus")
        public var privacyStatus: Google.YouTube.LiveBroadcastStatus.PrivacyStatus?
        @Named("recordingStatus")
        public var recordingStatus: Google.YouTube.LiveBroadcastStatus.RecordingStatus?
        @Named("selfDeclaredMadeForKids")
        public var selfDeclaredMadeForKids: Bool?

        public init(
            lifeCycleStatus: Google.YouTube.LiveBroadcastStatus.LifeCycleStatus? = nil,
            liveBroadcastPriority: Google.YouTube.LiveBroadcastStatus.LiveBroadcastPriority? = nil,
            madeForKids: Bool? = nil,
            privacyStatus: Google.YouTube.LiveBroadcastStatus.PrivacyStatus? = nil,
            recordingStatus: Google.YouTube.LiveBroadcastStatus.RecordingStatus? = nil,
            selfDeclaredMadeForKids: Bool? = nil
        ) {
            self.lifeCycleStatus = lifeCycleStatus
            self.liveBroadcastPriority = liveBroadcastPriority
            self.madeForKids = madeForKids
            self.privacyStatus = privacyStatus
            self.recordingStatus = recordingStatus
            self.selfDeclaredMadeForKids = selfDeclaredMadeForKids
        }
    }
}

extension Google.YouTube.LiveBroadcastStatus.LifeCycleStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "lifeCycleStatusUnspecified": .lifeCycleStatusUnspecified
            case "created": .created
            case "ready": .ready
            case "testing": .testing
            case "live": .live
            case "complete": .complete
            case "revoked": .revoked
            case "testStarting": .testStarting
            case "liveStarting": .liveStarting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lifeCycleStatusUnspecified: "lifeCycleStatusUnspecified"
        case .created: "created"
        case .ready: "ready"
        case .testing: "testing"
        case .live: "live"
        case .complete: "complete"
        case .revoked: "revoked"
        case .testStarting: "testStarting"
        case .liveStarting: "liveStarting"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.LiveBroadcastStatus.LiveBroadcastPriority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "liveBroadcastPriorityUnspecified": .liveBroadcastPriorityUnspecified
            case "low": .low
            case "normal": .normal
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .liveBroadcastPriorityUnspecified: "liveBroadcastPriorityUnspecified"
        case .low: "low"
        case .normal: "normal"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.LiveBroadcastStatus.PrivacyStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "unlisted": .unlisted
            case "private": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .unlisted: "unlisted"
        case .`private`: "private"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.LiveBroadcastStatus.RecordingStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "liveBroadcastRecordingStatusUnspecified": .liveBroadcastRecordingStatusUnspecified
            case "notRecording": .notRecording
            case "recording": .recording
            case "recorded": .recorded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .liveBroadcastRecordingStatusUnspecified: "liveBroadcastRecordingStatusUnspecified"
        case .notRecording: "notRecording"
        case .recording: "recording"
        case .recorded: "recorded"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.LiveBroadcastStatus {
    public enum LifeCycleStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lifeCycleStatusUnspecified
        case created
        case ready
        case testing
        case live
        case complete
        case revoked
        case testStarting
        case liveStarting
        case other(String)
    }
}

extension Google.YouTube.LiveBroadcastStatus {
    public enum LiveBroadcastPriority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case liveBroadcastPriorityUnspecified
        case low
        case normal
        case high
        case other(String)
    }
}

extension Google.YouTube.LiveBroadcastStatus {
    public enum PrivacyStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case unlisted
        case `private`
        case other(String)
    }
}

extension Google.YouTube.LiveBroadcastStatus {
    public enum RecordingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case liveBroadcastRecordingStatusUnspecified
        case notRecording
        case recording
        case recorded
        case other(String)
    }
}
