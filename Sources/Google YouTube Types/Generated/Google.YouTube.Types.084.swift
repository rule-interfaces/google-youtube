import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartyLinkStatus: Hashable, Sendable, JSON.Coded {
        @Named("linkStatus")
        public var linkStatus: Google.YouTube.ThirdPartyLinkStatus.LinkStatus?

        public init(linkStatus: Google.YouTube.ThirdPartyLinkStatus.LinkStatus? = nil) {
            self.linkStatus = linkStatus
        }
    }
}

extension Google.YouTube.ThirdPartyLinkStatus.LinkStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "failed": .failed
            case "pending": .pending
            case "linked": .linked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .failed: "failed"
        case .pending: "pending"
        case .linked: "linked"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ThirdPartyLinkStatus {
    public enum LinkStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case failed
        case pending
        case linked
        case other(String)
    }
}
