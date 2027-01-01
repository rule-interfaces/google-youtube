import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatMembershipGiftingDetails: Hashable, Sendable, JSON.Coded {
        @Named("giftMembershipsCount")
        public var giftMembershipsCount: Int32?
        @Named("giftMembershipsLevelName")
        public var giftMembershipsLevelName: String?

        public init(giftMembershipsCount: Int32? = nil, giftMembershipsLevelName: String? = nil) {
            self.giftMembershipsCount = giftMembershipsCount
            self.giftMembershipsLevelName = giftMembershipsLevelName
        }
    }
}
