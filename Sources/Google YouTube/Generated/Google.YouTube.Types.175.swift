import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuperChatEventSnippet: Hashable, Sendable, JSON.Coded {
        @Named("amountMicros")
        public var amountMicros: String?
        @Named("channelId")
        public var channelId: String?
        @Named("commentText")
        public var commentText: String?
        @Named("createdAt")
        public var createdAt: String?
        public var currency: String?
        @Named("displayString")
        public var displayString: String?
        @Named("isSuperStickerEvent")
        public var isSuperStickerEvent: Bool?
        @Named("messageType")
        public var messageType: Int64?
        @Named("superStickerMetadata")
        public var superStickerMetadata: Google.YouTube.SuperStickerMetadata?
        @Named("supporterDetails")
        public var supporterDetails: Google.YouTube.ChannelProfileDetails?

        public init(
            amountMicros: String? = nil,
            channelId: String? = nil,
            commentText: String? = nil,
            createdAt: String? = nil,
            currency: String? = nil,
            displayString: String? = nil,
            isSuperStickerEvent: Bool? = nil,
            messageType: Int64? = nil,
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
