public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatMessageSnippet: Hashable, Sendable, JSON.Coded {
        @Named("authorChannelId")
        public var authorChannelId: String?
        @Named("displayMessage")
        public var displayMessage: String?
        @Named("fanFundingEventDetails")
        public var fanFundingEventDetails: Google.YouTube.LiveChatFanFundingEventDetails?
        @Named("giftDetails")
        public var giftDetails: Google.YouTube.LiveChatGiftDetails?
        @Named("giftMembershipReceivedDetails")
        public var giftMembershipReceivedDetails: Google.YouTube.LiveChatGiftMembershipReceivedDetails?
        @Named("hasDisplayContent")
        public var hasDisplayContent: Bool?
        @Named("liveChatId")
        public var liveChatId: String?
        @Named("memberMilestoneChatDetails")
        public var memberMilestoneChatDetails: Google.YouTube.LiveChatMemberMilestoneChatDetails?
        @Named("membershipGiftingDetails")
        public var membershipGiftingDetails: Google.YouTube.LiveChatMembershipGiftingDetails?
        @Named("messageDeletedDetails")
        public var messageDeletedDetails: Google.YouTube.LiveChatMessageDeletedDetails?
        @Named("messageRetractedDetails")
        public var messageRetractedDetails: Google.YouTube.LiveChatMessageRetractedDetails?
        @Named("newSponsorDetails")
        public var newSponsorDetails: Google.YouTube.LiveChatNewSponsorDetails?
        @Named("pollDetails")
        public var pollDetails: Google.YouTube.LiveChatPollDetails?
        @Named("publishedAt")
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("superChatDetails")
        public var superChatDetails: Google.YouTube.LiveChatSuperChatDetails?
        @Named("superStickerDetails")
        public var superStickerDetails: Google.YouTube.LiveChatSuperStickerDetails?
        @Named("textMessageDetails")
        public var textMessageDetails: Google.YouTube.LiveChatTextMessageDetails?
        public var type: Google.YouTube.LiveChatMessageSnippet.TypeValue?
        @Named("userBannedDetails")
        public var userBannedDetails: Google.YouTube.LiveChatUserBannedMessageDetails?

        @inline(never)
        public init(
            authorChannelId: String? = nil,
            displayMessage: String? = nil,
            fanFundingEventDetails: Google.YouTube.LiveChatFanFundingEventDetails? = nil,
            giftDetails: Google.YouTube.LiveChatGiftDetails? = nil,
            giftMembershipReceivedDetails: Google.YouTube.LiveChatGiftMembershipReceivedDetails? = nil,
            hasDisplayContent: Bool? = nil,
            liveChatId: String? = nil,
            memberMilestoneChatDetails: Google.YouTube.LiveChatMemberMilestoneChatDetails? = nil,
            membershipGiftingDetails: Google.YouTube.LiveChatMembershipGiftingDetails? = nil,
            messageDeletedDetails: Google.YouTube.LiveChatMessageDeletedDetails? = nil,
            messageRetractedDetails: Google.YouTube.LiveChatMessageRetractedDetails? = nil,
            newSponsorDetails: Google.YouTube.LiveChatNewSponsorDetails? = nil,
            pollDetails: Google.YouTube.LiveChatPollDetails? = nil,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            superChatDetails: Google.YouTube.LiveChatSuperChatDetails? = nil,
            superStickerDetails: Google.YouTube.LiveChatSuperStickerDetails? = nil,
            textMessageDetails: Google.YouTube.LiveChatTextMessageDetails? = nil,
            type: Google.YouTube.LiveChatMessageSnippet.TypeValue? = nil,
            userBannedDetails: Google.YouTube.LiveChatUserBannedMessageDetails? = nil
        ) {
            self.authorChannelId = authorChannelId
            self.displayMessage = displayMessage
            self.fanFundingEventDetails = fanFundingEventDetails
            self.giftDetails = giftDetails
            self.giftMembershipReceivedDetails = giftMembershipReceivedDetails
            self.hasDisplayContent = hasDisplayContent
            self.liveChatId = liveChatId
            self.memberMilestoneChatDetails = memberMilestoneChatDetails
            self.membershipGiftingDetails = membershipGiftingDetails
            self.messageDeletedDetails = messageDeletedDetails
            self.messageRetractedDetails = messageRetractedDetails
            self.newSponsorDetails = newSponsorDetails
            self.pollDetails = pollDetails
            self.publishedAt = publishedAt
            self.superChatDetails = superChatDetails
            self.superStickerDetails = superStickerDetails
            self.textMessageDetails = textMessageDetails
            self.type = type
            self.userBannedDetails = userBannedDetails
        }
    }
}

extension Google.YouTube.LiveChatMessageSnippet.TypeValue {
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

    public var rawValue: String { description }

    public var description: String {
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

extension Google.YouTube.LiveChatMessageSnippet {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
    }
}
