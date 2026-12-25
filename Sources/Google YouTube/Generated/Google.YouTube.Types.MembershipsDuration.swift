import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembershipsDuration: Hashable, Sendable, JSON.Coded {
        @Named("memberTotalDurationMonths")
        public var memberTotalDurationMonths: Int64?
        @Named("memberSince")
        public var memberSince: String?

        public init(memberTotalDurationMonths: Int64? = nil, memberSince: String? = nil) {
            self.memberTotalDurationMonths = memberTotalDurationMonths
            self.memberSince = memberSince
        }
    }
}
