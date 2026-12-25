import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatMemberMilestoneChatDetails: Hashable, Sendable, JSON.Coded {
        @Named("memberMonth")
        public var memberMonth: Int64?
        @Named("memberLevelName")
        public var memberLevelName: String?
        @Named("userComment")
        public var userComment: String?

        public init(memberMonth: Int64? = nil, memberLevelName: String? = nil, userComment: String? = nil) {
            self.memberMonth = memberMonth
            self.memberLevelName = memberLevelName
            self.userComment = userComment
        }
    }
}
