import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveStreamStatus: Hashable, Sendable, JSON.Coded {
        @Named("healthStatus")
        public var healthStatus: Google.YouTube.LiveStreamHealthStatus?
        @Named("streamStatus")
        public var streamStatus: Google.YouTube.LiveStreamStatus.StreamStatus?

        public init(healthStatus: Google.YouTube.LiveStreamHealthStatus? = nil, streamStatus: Google.YouTube.LiveStreamStatus.StreamStatus? = nil) {
            self.healthStatus = healthStatus
            self.streamStatus = streamStatus
        }
    }
}

extension Google.YouTube.LiveStreamStatus.StreamStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "ready": .ready
            case "active": .active
            case "inactive": .inactive
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .ready: "ready"
        case .active: "active"
        case .inactive: "inactive"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.LiveStreamStatus {
    public enum StreamStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case ready
        case active
        case inactive
        case error
        case other(String)
    }
}
