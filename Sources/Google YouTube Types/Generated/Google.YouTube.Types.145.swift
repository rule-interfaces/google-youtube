public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatPollDetails: Hashable, Sendable, JSON.Coded {
        public var metadata: Google.YouTube.LiveChatPollDetailsPollMetadata?
        public var status: Google.YouTube.LiveChatPollDetails.Status?

        public init(metadata: Google.YouTube.LiveChatPollDetailsPollMetadata? = nil, status: Google.YouTube.LiveChatPollDetails.Status? = nil) {
            self.metadata = metadata
            self.status = status
        }
    }
}

extension Google.YouTube.LiveChatPollDetails.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "active": .active
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .active: "active"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.LiveChatPollDetails {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case active
        case closed
        case other(String)
    }
}
