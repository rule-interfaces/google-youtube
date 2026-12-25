import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatMessageSnippet: Hashable, Sendable, JSON.Coded {
        @Named("giftDetails")
        public var giftDetails: Google.YouTube.LiveChatGiftDetails?
        @Named("messageDeletedDetails")
        public var messageDeletedDetails: Google.YouTube.LiveChatMessageDeletedDetails?
        @Named("giftMembershipReceivedDetails")
        public var giftMembershipReceivedDetails: Google.YouTube.LiveChatGiftMembershipReceivedDetails?
        @Named("liveChatId")
        public var liveChatId: String?
        @Named("membershipGiftingDetails")
        public var membershipGiftingDetails: Google.YouTube.LiveChatMembershipGiftingDetails?
        @Named("superChatDetails")
        public var superChatDetails: Google.YouTube.LiveChatSuperChatDetails?
        @Named("pollDetails")
        public var pollDetails: Google.YouTube.LiveChatPollDetails?
        @Named("textMessageDetails")
        public var textMessageDetails: Google.YouTube.LiveChatTextMessageDetails?
        @Named("hasDisplayContent")
        public var hasDisplayContent: Bool?
        @Named("displayMessage")
        public var displayMessage: String?
        @Named("authorChannelId")
        public var authorChannelId: String?
        @Named("publishedAt")
        public var publishedAt: String?
        @Named("fanFundingEventDetails")
        public var fanFundingEventDetails: Google.YouTube.LiveChatFanFundingEventDetails?
        @Named("userBannedDetails")
        public var userBannedDetails: Google.YouTube.LiveChatUserBannedMessageDetails?
        @Named("memberMilestoneChatDetails")
        public var memberMilestoneChatDetails: Google.YouTube.LiveChatMemberMilestoneChatDetails?
        @Named("messageRetractedDetails")
        public var messageRetractedDetails: Google.YouTube.LiveChatMessageRetractedDetails?
        @Named("newSponsorDetails")
        public var newSponsorDetails: Google.YouTube.LiveChatNewSponsorDetails?
        @Named("superStickerDetails")
        public var superStickerDetails: Google.YouTube.LiveChatSuperStickerDetails?
        public var type: Google.YouTube.LiveChatMessageSnippet.TypeValue?

        public init(
            giftDetails: Google.YouTube.LiveChatGiftDetails? = nil,
            messageDeletedDetails: Google.YouTube.LiveChatMessageDeletedDetails? = nil,
            giftMembershipReceivedDetails: Google.YouTube.LiveChatGiftMembershipReceivedDetails? = nil,
            liveChatId: String? = nil,
            membershipGiftingDetails: Google.YouTube.LiveChatMembershipGiftingDetails? = nil,
            superChatDetails: Google.YouTube.LiveChatSuperChatDetails? = nil,
            pollDetails: Google.YouTube.LiveChatPollDetails? = nil,
            textMessageDetails: Google.YouTube.LiveChatTextMessageDetails? = nil,
            hasDisplayContent: Bool? = nil,
            displayMessage: String? = nil,
            authorChannelId: String? = nil,
            publishedAt: String? = nil,
            fanFundingEventDetails: Google.YouTube.LiveChatFanFundingEventDetails? = nil,
            userBannedDetails: Google.YouTube.LiveChatUserBannedMessageDetails? = nil,
            memberMilestoneChatDetails: Google.YouTube.LiveChatMemberMilestoneChatDetails? = nil,
            messageRetractedDetails: Google.YouTube.LiveChatMessageRetractedDetails? = nil,
            newSponsorDetails: Google.YouTube.LiveChatNewSponsorDetails? = nil,
            superStickerDetails: Google.YouTube.LiveChatSuperStickerDetails? = nil,
            type: Google.YouTube.LiveChatMessageSnippet.TypeValue? = nil
        ) {
            self.giftDetails = giftDetails
            self.messageDeletedDetails = messageDeletedDetails
            self.giftMembershipReceivedDetails = giftMembershipReceivedDetails
            self.liveChatId = liveChatId
            self.membershipGiftingDetails = membershipGiftingDetails
            self.superChatDetails = superChatDetails
            self.pollDetails = pollDetails
            self.textMessageDetails = textMessageDetails
            self.hasDisplayContent = hasDisplayContent
            self.displayMessage = displayMessage
            self.authorChannelId = authorChannelId
            self.publishedAt = publishedAt
            self.fanFundingEventDetails = fanFundingEventDetails
            self.userBannedDetails = userBannedDetails
            self.memberMilestoneChatDetails = memberMilestoneChatDetails
            self.messageRetractedDetails = messageRetractedDetails
            self.newSponsorDetails = newSponsorDetails
            self.superStickerDetails = superStickerDetails
            self.type = type
        }
    }
}

extension Google.YouTube.LiveChatMessageSnippet {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case invalidType
        case textMessageEvent
        case tombstone
        case fanFundingEvent
        case chatEndedEvent
        case sponsorOnlyModeStartedEvent
        case sponsorOnlyModeEndedEvent
        case newSponsorEvent
        case memberMilestoneChatEvent
        case membershipGiftingEvent
        case giftMembershipReceivedEvent
        case messageDeletedEvent
        case messageRetractedEvent
        case userBannedEvent
        case superChatEvent
        case superStickerEvent
        case pollEvent
        case giftEvent
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "invalidType": .invalidType
                case "textMessageEvent": .textMessageEvent
                case "tombstone": .tombstone
                case "fanFundingEvent": .fanFundingEvent
                case "chatEndedEvent": .chatEndedEvent
                case "sponsorOnlyModeStartedEvent": .sponsorOnlyModeStartedEvent
                case "sponsorOnlyModeEndedEvent": .sponsorOnlyModeEndedEvent
                case "newSponsorEvent": .newSponsorEvent
                case "memberMilestoneChatEvent": .memberMilestoneChatEvent
                case "membershipGiftingEvent": .membershipGiftingEvent
                case "giftMembershipReceivedEvent": .giftMembershipReceivedEvent
                case "messageDeletedEvent": .messageDeletedEvent
                case "messageRetractedEvent": .messageRetractedEvent
                case "userBannedEvent": .userBannedEvent
                case "superChatEvent": .superChatEvent
                case "superStickerEvent": .superStickerEvent
                case "pollEvent": .pollEvent
                case "giftEvent": .giftEvent
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .invalidType: "invalidType"
            case .textMessageEvent: "textMessageEvent"
            case .tombstone: "tombstone"
            case .fanFundingEvent: "fanFundingEvent"
            case .chatEndedEvent: "chatEndedEvent"
            case .sponsorOnlyModeStartedEvent: "sponsorOnlyModeStartedEvent"
            case .sponsorOnlyModeEndedEvent: "sponsorOnlyModeEndedEvent"
            case .newSponsorEvent: "newSponsorEvent"
            case .memberMilestoneChatEvent: "memberMilestoneChatEvent"
            case .membershipGiftingEvent: "membershipGiftingEvent"
            case .giftMembershipReceivedEvent: "giftMembershipReceivedEvent"
            case .messageDeletedEvent: "messageDeletedEvent"
            case .messageRetractedEvent: "messageRetractedEvent"
            case .userBannedEvent: "userBannedEvent"
            case .superChatEvent: "superChatEvent"
            case .superStickerEvent: "superStickerEvent"
            case .pollEvent: "pollEvent"
            case .giftEvent: "giftEvent"
            case .other(let value): value
            }
        }
    }
}
