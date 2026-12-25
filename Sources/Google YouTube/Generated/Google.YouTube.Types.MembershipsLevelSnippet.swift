import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembershipsLevelSnippet: Hashable, Sendable, JSON.Coded {
        @Named("creatorChannelId")
        public var creatorChannelId: String?
        @Named("levelDetails")
        public var levelDetails: Google.YouTube.LevelDetails?

        public init(creatorChannelId: String? = nil, levelDetails: Google.YouTube.LevelDetails? = nil) {
            self.creatorChannelId = creatorChannelId
            self.levelDetails = levelDetails
        }
    }
}
