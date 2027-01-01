public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuperChatEventSnippet: Hashable, Sendable, JSON.Coded {
        @Named("amountMicros")
        public var amountMicros: Coder::Coder.Text<UInt64>?
        @Named("channelId")
        public var channelId: String?
        @Named("commentText")
        public var commentText: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var currency: String?
        @Named("displayString")
        public var displayString: String?
        @Named("isSuperStickerEvent")
        public var isSuperStickerEvent: Bool?
        @Named("messageType")
        public var messageType: UInt32?
        @Named("superStickerMetadata")
        public var superStickerMetadata: Google.YouTube.SuperStickerMetadata?
        @Named("supporterDetails")
        public var supporterDetails: Google.YouTube.ChannelProfileDetails?

        public init(
            amountMicros: Coder::Coder.Text<UInt64>? = nil,
            channelId: String? = nil,
            commentText: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currency: String? = nil,
            displayString: String? = nil,
            isSuperStickerEvent: Bool? = nil,
            messageType: UInt32? = nil,
            superStickerMetadata: Google.YouTube.SuperStickerMetadata? = nil,
            supporterDetails: Google.YouTube.ChannelProfileDetails? = nil
        ) {
            self.amountMicros = amountMicros
            self.channelId = channelId
            self.commentText = commentText
            self.createdAt = createdAt
            self.currency = currency
            self.displayString = displayString
            self.isSuperStickerEvent = isSuperStickerEvent
            self.messageType = messageType
            self.superStickerMetadata = superStickerMetadata
            self.supporterDetails = supporterDetails
        }
    }
}
