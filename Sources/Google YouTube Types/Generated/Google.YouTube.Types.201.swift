import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembershipsDurationAtLevel: Hashable, Sendable, JSON.Coded {
        public var level: String?
        @Named("memberSince")
        public var memberSince: String?
        @Named("memberTotalDurationMonths")
        public var memberTotalDurationMonths: Int32?

        public init(level: String? = nil, memberSince: String? = nil, memberTotalDurationMonths: Int32? = nil) {
            self.level = level
            self.memberSince = memberSince
            self.memberTotalDurationMonths = memberTotalDurationMonths
        }
    }
}
