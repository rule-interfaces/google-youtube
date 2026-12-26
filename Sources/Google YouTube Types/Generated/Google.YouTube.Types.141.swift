public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveStreamHealthStatus: Hashable, Sendable, JSON.Coded {
        @Named("configurationIssues")
        public var configurationIssues: [Google.YouTube.LiveStreamConfigurationIssue]?
        @Named("lastUpdateTimeSeconds")
        public var lastUpdateTimeSeconds: Coder::Coder.Text<UInt64>?
        public var status: Google.YouTube.LiveStreamHealthStatus.Status?

        public init(
            configurationIssues: [Google.YouTube.LiveStreamConfigurationIssue]? = nil,
            lastUpdateTimeSeconds: Coder::Coder.Text<UInt64>? = nil,
            status: Google.YouTube.LiveStreamHealthStatus.Status? = nil
        ) {
            self.configurationIssues = configurationIssues
            self.lastUpdateTimeSeconds = lastUpdateTimeSeconds
            self.status = status
        }
    }
}

extension Google.YouTube.LiveStreamHealthStatus.Status {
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

    public var rawValue: String { description }

    public var description: String {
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

extension Google.YouTube.LiveStreamHealthStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case ok
        case bad
        case noData
        case revoked
        case other(String)
    }
}
