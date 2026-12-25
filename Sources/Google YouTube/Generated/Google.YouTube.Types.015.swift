import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelAuditDetails: Hashable, Sendable, JSON.Coded {
        @Named("communityGuidelinesGoodStanding")
        public var communityGuidelinesGoodStanding: Bool?
        @Named("contentIdClaimsGoodStanding")
        public var contentIdClaimsGoodStanding: Bool?
        @Named("copyrightStrikesGoodStanding")
        public var copyrightStrikesGoodStanding: Bool?

        public init(communityGuidelinesGoodStanding: Bool? = nil, contentIdClaimsGoodStanding: Bool? = nil, copyrightStrikesGoodStanding: Bool? = nil) {
            self.communityGuidelinesGoodStanding = communityGuidelinesGoodStanding
            self.contentIdClaimsGoodStanding = contentIdClaimsGoodStanding
            self.copyrightStrikesGoodStanding = copyrightStrikesGoodStanding
        }
    }
}
