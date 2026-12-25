import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuperChatEventSnippet: Hashable, Sendable, JSON.Coded {
        @Named("channelId")
        public var channelId: String?
        @Named("commentText")
        public var commentText: String?
        @Named("superStickerMetadata")
        public var superStickerMetadata: Google.YouTube.SuperStickerMetadata?
        public var currency: String?
        @Named("createdAt")
        public var createdAt: String?
        @Named("messageType")
        public var messageType: Int64?
        @Named("supporterDetails")
        public var supporterDetails: Google.YouTube.ChannelProfileDetails?
        @Named("amountMicros")
        public var amountMicros: String?
        @Named("displayString")
        public var displayString: String?
        @Named("isSuperStickerEvent")
        public var isSuperStickerEvent: Bool?

        public init(
            channelId: String? = nil,
            commentText: String? = nil,
            superStickerMetadata: Google.YouTube.SuperStickerMetadata? = nil,
            currency: String? = nil,
            createdAt: String? = nil,
            messageType: Int64? = nil,
            supporterDetails: Google.YouTube.ChannelProfileDetails? = nil,
            amountMicros: String? = nil,
            displayString: String? = nil,
            isSuperStickerEvent: Bool? = nil
        ) {
            self.channelId = channelId
            self.commentText = commentText
            self.superStickerMetadata = superStickerMetadata
            self.currency = currency
            self.createdAt = createdAt
            self.messageType = messageType
            self.supporterDetails = supporterDetails
            self.amountMicros = amountMicros
            self.displayString = displayString
            self.isSuperStickerEvent = isSuperStickerEvent
        }
    }
}
