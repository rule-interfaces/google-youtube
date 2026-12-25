import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatGiftMembershipReceivedDetails: Hashable, Sendable, JSON.Coded {
        @Named("memberLevelName")
        public var memberLevelName: String?
        @Named("associatedMembershipGiftingMessageId")
        public var associatedMembershipGiftingMessageId: String?
        @Named("gifterChannelId")
        public var gifterChannelId: String?

        public init(memberLevelName: String? = nil, associatedMembershipGiftingMessageId: String? = nil, gifterChannelId: String? = nil) {
            self.memberLevelName = memberLevelName
            self.associatedMembershipGiftingMessageId = associatedMembershipGiftingMessageId
            self.gifterChannelId = gifterChannelId
        }
    }
}
