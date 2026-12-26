import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatGiftMembershipReceivedDetails: Hashable, Sendable, JSON.Coded {
        @Named("associatedMembershipGiftingMessageId")
        public var associatedMembershipGiftingMessageId: String?
        @Named("gifterChannelId")
        public var gifterChannelId: String?
        @Named("memberLevelName")
        public var memberLevelName: String?

        public init(associatedMembershipGiftingMessageId: String? = nil, gifterChannelId: String? = nil, memberLevelName: String? = nil) {
            self.associatedMembershipGiftingMessageId = associatedMembershipGiftingMessageId
            self.gifterChannelId = gifterChannelId
            self.memberLevelName = memberLevelName
        }
    }
}
