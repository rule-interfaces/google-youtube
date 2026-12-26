public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatUserBannedMessageDetails: Hashable, Sendable, JSON.Coded {
        @Named("banDurationSeconds")
        public var banDurationSeconds: Coder::Coder.Text<UInt64>?
        @Named("banType")
        public var banType: Google.YouTube.LiveChatUserBannedMessageDetails.BanType?
        @Named("bannedUserDetails")
        public var bannedUserDetails: Google.YouTube.ChannelProfileDetails?

        public init(
            banDurationSeconds: Coder::Coder.Text<UInt64>? = nil,
            banType: Google.YouTube.LiveChatUserBannedMessageDetails.BanType? = nil,
            bannedUserDetails: Google.YouTube.ChannelProfileDetails? = nil
        ) {
            self.banDurationSeconds = banDurationSeconds
            self.banType = banType
            self.bannedUserDetails = bannedUserDetails
        }
    }
}

extension Google.YouTube.LiveChatUserBannedMessageDetails.BanType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "permanent": .permanent
            case "temporary": .temporary
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .permanent: "permanent"
        case .temporary: "temporary"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.LiveChatUserBannedMessageDetails {
    public enum BanType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case permanent
        case temporary
        case other(String)
    }
}
