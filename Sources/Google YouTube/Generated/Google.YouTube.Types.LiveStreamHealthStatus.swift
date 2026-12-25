import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveStreamHealthStatus: Hashable, Sendable, JSON.Coded {
        public var status: Google.YouTube.LiveStreamHealthStatus.Status?
        @Named("lastUpdateTimeSeconds")
        public var lastUpdateTimeSeconds: String?
        @Named("configurationIssues")
        public var configurationIssues: [Google.YouTube.LiveStreamConfigurationIssue]?

        public init(status: Google.YouTube.LiveStreamHealthStatus.Status? = nil, lastUpdateTimeSeconds: String? = nil, configurationIssues: [Google.YouTube.LiveStreamConfigurationIssue]? = nil) {
            self.status = status
            self.lastUpdateTimeSeconds = lastUpdateTimeSeconds
            self.configurationIssues = configurationIssues
        }
    }
}

extension Google.YouTube.LiveStreamHealthStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case good
        case ok
        case bad
        case noData
        case revoked
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "good": .good
                case "ok": .ok
                case "bad": .bad
                case "noData": .noData
                case "revoked": .revoked
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .good: "good"
            case .ok: "ok"
            case .bad: "bad"
            case .noData: "noData"
            case .revoked: "revoked"
            case .other(let value): value
            }
        }
    }
}
