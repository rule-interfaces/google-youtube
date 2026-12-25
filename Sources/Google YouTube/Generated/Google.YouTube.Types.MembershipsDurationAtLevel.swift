import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembershipsDurationAtLevel: Hashable, Sendable, JSON.Coded {
        @Named("memberTotalDurationMonths")
        public var memberTotalDurationMonths: Int64?
        public var level: String?
        @Named("memberSince")
        public var memberSince: String?

        public init(memberTotalDurationMonths: Int64? = nil, level: String? = nil, memberSince: String? = nil) {
            self.memberTotalDurationMonths = memberTotalDurationMonths
            self.level = level
            self.memberSince = memberSince
        }
    }
}
