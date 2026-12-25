import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatMemberMilestoneChatDetails: Hashable, Sendable, JSON.Coded {
        @Named("memberLevelName")
        public var memberLevelName: String?
        @Named("memberMonth")
        public var memberMonth: Int64?
        @Named("userComment")
        public var userComment: String?

        public init(memberLevelName: String? = nil, memberMonth: Int64? = nil, userComment: String? = nil) {
            self.memberLevelName = memberLevelName
            self.memberMonth = memberMonth
            self.userComment = userComment
        }
    }
}
