import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelStatus: Hashable, Sendable, JSON.Coded {
        @Named("madeForKids")
        public var madeForKids: Bool?
        @Named("longUploadsStatus")
        public var longUploadsStatus: Google.YouTube.ChannelStatus.LongUploadsStatus?
        @Named("selfDeclaredMadeForKids")
        public var selfDeclaredMadeForKids: Bool?
        @Named("isLinked")
        public var isLinked: Bool?
        @Named("isChannelMonetizationEnabled")
        public var isChannelMonetizationEnabled: Bool?
        @Named("privacyStatus")
        public var privacyStatus: Google.YouTube.ChannelStatus.PrivacyStatus?

        public init(
            madeForKids: Bool? = nil,
            longUploadsStatus: Google.YouTube.ChannelStatus.LongUploadsStatus? = nil,
            selfDeclaredMadeForKids: Bool? = nil,
            isLinked: Bool? = nil,
            isChannelMonetizationEnabled: Bool? = nil,
            privacyStatus: Google.YouTube.ChannelStatus.PrivacyStatus? = nil
        ) {
            self.madeForKids = madeForKids
            self.longUploadsStatus = longUploadsStatus
            self.selfDeclaredMadeForKids = selfDeclaredMadeForKids
            self.isLinked = isLinked
            self.isChannelMonetizationEnabled = isChannelMonetizationEnabled
            self.privacyStatus = privacyStatus
        }
    }
}

extension Google.YouTube.ChannelStatus {
    public enum LongUploadsStatus: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case longUploadsUnspecified
        case allowed
        case eligible
        case disallowed
        case other(String)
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
        public var rawValue: String {
            switch self {
            case .longUploadsUnspecified: "longUploadsUnspecified"
            case .allowed: "allowed"
            case .eligible: "eligible"
            case .disallowed: "disallowed"
            case .other(let value): value
            }
        }
    }
}

extension Google.YouTube.ChannelStatus {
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
