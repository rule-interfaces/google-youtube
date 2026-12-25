import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelProfileDetails: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        @Named("channelUrl")
        public var channelUrl: String?
        @Named("channelId")
        public var channelId: String?
        @Named("profileImageUrl")
        public var profileImageUrl: String?

        public init(displayName: String? = nil, channelUrl: String? = nil, channelId: String? = nil, profileImageUrl: String? = nil) {
            self.displayName = displayName
            self.channelUrl = channelUrl
            self.channelId = channelId
            self.profileImageUrl = profileImageUrl
        }
    }
}
