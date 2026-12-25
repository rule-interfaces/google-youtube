import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembershipsDetails: Hashable, Sendable, JSON.Coded {
        @Named("accessibleLevels")
        public var accessibleLevels: [String]?
        @Named("membershipsDuration")
        public var membershipsDuration: Google.YouTube.MembershipsDuration?
        @Named("membershipsDurationAtLevels")
        public var membershipsDurationAtLevels: [Google.YouTube.MembershipsDurationAtLevel]?
        @Named("highestAccessibleLevelDisplayName")
        public var highestAccessibleLevelDisplayName: String?
        @Named("highestAccessibleLevel")
        public var highestAccessibleLevel: String?

        public init(
            accessibleLevels: [String]? = nil,
            membershipsDuration: Google.YouTube.MembershipsDuration? = nil,
            membershipsDurationAtLevels: [Google.YouTube.MembershipsDurationAtLevel]? = nil,
            highestAccessibleLevelDisplayName: String? = nil,
            highestAccessibleLevel: String? = nil
        ) {
            self.accessibleLevels = accessibleLevels
            self.membershipsDuration = membershipsDuration
            self.membershipsDurationAtLevels = membershipsDurationAtLevels
            self.highestAccessibleLevelDisplayName = highestAccessibleLevelDisplayName
            self.highestAccessibleLevel = highestAccessibleLevel
        }
    }
}
