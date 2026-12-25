import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistStatus: Hashable, Sendable, JSON.Coded {
        @Named("privacyStatus")
        public var privacyStatus: Google.YouTube.PlaylistStatus.PrivacyStatus?
        @Named("podcastStatus")
        public var podcastStatus: Google.YouTube.PlaylistStatus.PodcastStatus?

        public init(privacyStatus: Google.YouTube.PlaylistStatus.PrivacyStatus? = nil, podcastStatus: Google.YouTube.PlaylistStatus.PodcastStatus? = nil) {
            self.privacyStatus = privacyStatus
            self.podcastStatus = podcastStatus
        }
    }
}

extension Google.YouTube.PlaylistStatus {
    public enum PrivacyStatus: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case `public`
        case unlisted
        case `private`
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "public": .`public`
                case "unlisted": .unlisted
                case "private": .`private`
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .`public`: "public"
            case .unlisted: "unlisted"
            case .`private`: "private"
            case .other(let value): value
            }
        }
    }
}

extension Google.YouTube.PlaylistStatus {
    public enum PodcastStatus: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case enabled
        case disabled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "enabled": .enabled
                case "disabled": .disabled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .enabled: "enabled"
            case .disabled: "disabled"
            case .other(let value): value
            }
        }
    }
}
