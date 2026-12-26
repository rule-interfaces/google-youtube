import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistStatus: Hashable, Sendable, JSON.Coded {
        @Named("podcastStatus")
        public var podcastStatus: Google.YouTube.PlaylistStatus.PodcastStatus?
        @Named("privacyStatus")
        public var privacyStatus: Google.YouTube.PlaylistStatus.PrivacyStatus?

        public init(podcastStatus: Google.YouTube.PlaylistStatus.PodcastStatus? = nil, privacyStatus: Google.YouTube.PlaylistStatus.PrivacyStatus? = nil) {
            self.podcastStatus = podcastStatus
            self.privacyStatus = privacyStatus
        }
    }
}

extension Google.YouTube.PlaylistStatus.PodcastStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.PlaylistStatus.PrivacyStatus {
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

extension Google.YouTube.PlaylistStatus {
    public enum PodcastStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Google.YouTube.PlaylistStatus {
    public enum PrivacyStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case unlisted
        case `private`
        case other(String)
    }
}
