public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatBanSnippet: Hashable, Sendable, JSON.Coded {
        @Named("banDurationSeconds")
        public var banDurationSeconds: Coder::Coder.Text<UInt64>?
        @Named("bannedUserDetails")
        public var bannedUserDetails: Google.YouTube.ChannelProfileDetails?
        @Named("liveChatId")
        public var liveChatId: String?
        public var type: Google.YouTube.LiveChatBanSnippet.TypeValue?

        public init(
            banDurationSeconds: Coder::Coder.Text<UInt64>? = nil,
            bannedUserDetails: Google.YouTube.ChannelProfileDetails? = nil,
            liveChatId: String? = nil,
            type: Google.YouTube.LiveChatBanSnippet.TypeValue? = nil
        ) {
            self.banDurationSeconds = banDurationSeconds
            self.bannedUserDetails = bannedUserDetails
            self.liveChatId = liveChatId
            self.type = type
        }
    }
}

extension Google.YouTube.LiveChatBanSnippet.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "liveChatBanTypeUnspecified": .liveChatBanTypeUnspecified
            case "permanent": .permanent
            case "temporary": .temporary
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .liveChatBanTypeUnspecified: "liveChatBanTypeUnspecified"
        case .permanent: "permanent"
        case .temporary: "temporary"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.LiveChatBanSnippet {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case liveChatBanTypeUnspecified
        case permanent
        case temporary
        case other(String)
    }
}
