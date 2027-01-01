import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistItemStatus: Hashable, Sendable, JSON.Coded {
        @Named("privacyStatus")
        public var privacyStatus: Google.YouTube.PlaylistItemStatus.PrivacyStatus?

        public init(privacyStatus: Google.YouTube.PlaylistItemStatus.PrivacyStatus? = nil) {
            self.privacyStatus = privacyStatus
        }
    }
}

extension Google.YouTube.PlaylistItemStatus.PrivacyStatus {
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

extension Google.YouTube.PlaylistItemStatus {
    public enum PrivacyStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case unlisted
        case `private`
        case other(String)
    }
}
