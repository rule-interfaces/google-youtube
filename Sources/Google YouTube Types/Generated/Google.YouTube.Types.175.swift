import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberSnippet: Hashable, Sendable, JSON.Coded {
        @Named("creatorChannelId")
        public var creatorChannelId: String?
        @Named("memberDetails")
        public var memberDetails: Google.YouTube.ChannelProfileDetails?
        @Named("membershipsDetails")
        public var membershipsDetails: Google.YouTube.MembershipsDetails?

        public init(creatorChannelId: String? = nil, memberDetails: Google.YouTube.ChannelProfileDetails? = nil, membershipsDetails: Google.YouTube.MembershipsDetails? = nil) {
            self.creatorChannelId = creatorChannelId
            self.memberDetails = memberDetails
            self.membershipsDetails = membershipsDetails
        }
    }
}
