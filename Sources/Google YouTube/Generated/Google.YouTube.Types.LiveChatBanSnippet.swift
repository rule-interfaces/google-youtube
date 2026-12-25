import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatBanSnippet: Hashable, Sendable, JSON.Coded {
        public var type: Google.YouTube.LiveChatBanSnippet.TypeValue?
        @Named("liveChatId")
        public var liveChatId: String?
        @Named("bannedUserDetails")
        public var bannedUserDetails: Google.YouTube.ChannelProfileDetails?
        @Named("banDurationSeconds")
        public var banDurationSeconds: String?

        public init(
            type: Google.YouTube.LiveChatBanSnippet.TypeValue? = nil,
            liveChatId: String? = nil,
            bannedUserDetails: Google.YouTube.ChannelProfileDetails? = nil,
            banDurationSeconds: String? = nil
        ) {
            self.type = type
            self.liveChatId = liveChatId
            self.bannedUserDetails = bannedUserDetails
            self.banDurationSeconds = banDurationSeconds
        }
    }
}

extension Google.YouTube.LiveChatBanSnippet {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case liveChatBanTypeUnspecified
        case permanent
        case temporary
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "liveChatBanTypeUnspecified": .liveChatBanTypeUnspecified
                case "permanent": .permanent
                case "temporary": .temporary
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .liveChatBanTypeUnspecified: "liveChatBanTypeUnspecified"
            case .permanent: "permanent"
            case .temporary: "temporary"
            case .other(let value): value
            }
        }
    }
}
