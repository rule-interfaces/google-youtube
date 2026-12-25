public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatPollDetails: Hashable, Sendable, JSON.Coded {
        public var status: Google.YouTube.LiveChatPollDetails.Status?
        public var metadata: Google.YouTube.LiveChatPollDetailsPollMetadata?

        public init(status: Google.YouTube.LiveChatPollDetails.Status? = nil, metadata: Google.YouTube.LiveChatPollDetailsPollMetadata? = nil) {
            self.status = status
            self.metadata = metadata
        }
    }
}

extension Google.YouTube.LiveChatPollDetails {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case unknown
        case active
        case closed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "unknown": .unknown
                case "active": .active
                case "closed": .closed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .unknown: "unknown"
            case .active: "active"
            case .closed: "closed"
            case .other(let value): value
            }
        }
    }
}
