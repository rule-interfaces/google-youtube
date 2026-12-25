import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatNewSponsorDetails: Hashable, Sendable, JSON.Coded {
        @Named("isUpgrade")
        public var isUpgrade: Bool?
        @Named("memberLevelName")
        public var memberLevelName: String?

        public init(isUpgrade: Bool? = nil, memberLevelName: String? = nil) {
            self.isUpgrade = isUpgrade
            self.memberLevelName = memberLevelName
        }
    }
}
