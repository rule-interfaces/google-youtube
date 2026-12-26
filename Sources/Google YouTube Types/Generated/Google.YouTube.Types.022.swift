import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelStatus: Hashable, Sendable, JSON.Coded {
        @Named("isChannelMonetizationEnabled")
        public var isChannelMonetizationEnabled: Bool?
        @Named("isLinked")
        public var isLinked: Bool?
        @Named("longUploadsStatus")
        public var longUploadsStatus: Google.YouTube.ChannelStatus.LongUploadsStatus?
        @Named("madeForKids")
        public var madeForKids: Bool?
        @Named("privacyStatus")
        public var privacyStatus: Google.YouTube.ChannelStatus.PrivacyStatus?
        @Named("selfDeclaredMadeForKids")
        public var selfDeclaredMadeForKids: Bool?

        public init(
            isChannelMonetizationEnabled: Bool? = nil,
            isLinked: Bool? = nil,
            longUploadsStatus: Google.YouTube.ChannelStatus.LongUploadsStatus? = nil,
            madeForKids: Bool? = nil,
            privacyStatus: Google.YouTube.ChannelStatus.PrivacyStatus? = nil,
            selfDeclaredMadeForKids: Bool? = nil
        ) {
            self.isChannelMonetizationEnabled = isChannelMonetizationEnabled
            self.isLinked = isLinked
            self.longUploadsStatus = longUploadsStatus
            self.madeForKids = madeForKids
            self.privacyStatus = privacyStatus
            self.selfDeclaredMadeForKids = selfDeclaredMadeForKids
        }
    }
}

extension Google.YouTube.ChannelStatus.LongUploadsStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "longUploadsUnspecified": .longUploadsUnspecified
            case "allowed": .allowed
            case "eligible": .eligible
            case "disallowed": .disallowed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .longUploadsUnspecified: "longUploadsUnspecified"
        case .allowed: "allowed"
        case .eligible: "eligible"
        case .disallowed: "disallowed"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ChannelStatus.PrivacyStatus {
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

extension Google.YouTube.ChannelStatus {
    public enum LongUploadsStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case longUploadsUnspecified
        case allowed
        case eligible
        case disallowed
        case other(String)
    }
}

extension Google.YouTube.ChannelStatus {
    public enum PrivacyStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case unlisted
        case `private`
        case other(String)
    }
}
