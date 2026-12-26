import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembershipsDuration: Hashable, Sendable, JSON.Coded {
        @Named("memberSince")
        public var memberSince: String?
        @Named("memberTotalDurationMonths")
        public var memberTotalDurationMonths: Int32?

        public init(memberSince: String? = nil, memberTotalDurationMonths: Int32? = nil) {
            self.memberSince = memberSince
            self.memberTotalDurationMonths = memberTotalDurationMonths
        }
    }
}
