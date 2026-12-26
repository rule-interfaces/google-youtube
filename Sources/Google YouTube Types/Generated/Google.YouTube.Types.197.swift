import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembershipsDetails: Hashable, Sendable, JSON.Coded {
        @Named("accessibleLevels")
        public var accessibleLevels: [String]?
        @Named("highestAccessibleLevel")
        public var highestAccessibleLevel: String?
        @Named("highestAccessibleLevelDisplayName")
        public var highestAccessibleLevelDisplayName: String?
        @Named("membershipsDuration")
        public var membershipsDuration: Google.YouTube.MembershipsDuration?
        @Named("membershipsDurationAtLevels")
        public var membershipsDurationAtLevels: [Google.YouTube.MembershipsDurationAtLevel]?

        public init(
            accessibleLevels: [String]? = nil,
            highestAccessibleLevel: String? = nil,
            highestAccessibleLevelDisplayName: String? = nil,
            membershipsDuration: Google.YouTube.MembershipsDuration? = nil,
            membershipsDurationAtLevels: [Google.YouTube.MembershipsDurationAtLevel]? = nil
        ) {
            self.accessibleLevels = accessibleLevels
            self.highestAccessibleLevel = highestAccessibleLevel
            self.highestAccessibleLevelDisplayName = highestAccessibleLevelDisplayName
            self.membershipsDuration = membershipsDuration
            self.membershipsDurationAtLevels = membershipsDurationAtLevels
        }
    }
}
