import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatUserBannedMessageDetails: Hashable, Sendable, JSON.Coded {
        @Named("banType")
        public var banType: Google.YouTube.LiveChatUserBannedMessageDetails.BanType?
        @Named("banDurationSeconds")
        public var banDurationSeconds: String?
        @Named("bannedUserDetails")
        public var bannedUserDetails: Google.YouTube.ChannelProfileDetails?

        public init(banType: Google.YouTube.LiveChatUserBannedMessageDetails.BanType? = nil, banDurationSeconds: String? = nil, bannedUserDetails: Google.YouTube.ChannelProfileDetails? = nil) {
            self.banType = banType
            self.banDurationSeconds = banDurationSeconds
            self.bannedUserDetails = bannedUserDetails
        }
    }
}

extension Google.YouTube.LiveChatUserBannedMessageDetails {
    public enum BanType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case permanent
        case temporary
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "permanent": .permanent
                case "temporary": .temporary
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .permanent: "permanent"
            case .temporary: "temporary"
            case .other(let value): value
            }
        }
    }
}
