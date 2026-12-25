import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelAuditDetails: Hashable, Sendable, JSON.Coded {
        @Named("communityGuidelinesGoodStanding")
        public var communityGuidelinesGoodStanding: Bool?
        @Named("copyrightStrikesGoodStanding")
        public var copyrightStrikesGoodStanding: Bool?
        @Named("contentIdClaimsGoodStanding")
        public var contentIdClaimsGoodStanding: Bool?

        public init(communityGuidelinesGoodStanding: Bool? = nil, copyrightStrikesGoodStanding: Bool? = nil, contentIdClaimsGoodStanding: Bool? = nil) {
            self.communityGuidelinesGoodStanding = communityGuidelinesGoodStanding
            self.copyrightStrikesGoodStanding = copyrightStrikesGoodStanding
            self.contentIdClaimsGoodStanding = contentIdClaimsGoodStanding
        }
    }
}
