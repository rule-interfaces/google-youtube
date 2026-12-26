import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelProfileDetails: Hashable, Sendable, JSON.Coded {
        @Named("channelId")
        public var channelId: String?
        @Named("channelUrl")
        public var channelUrl: String?
        @Named("displayName")
        public var displayName: String?
        @Named("profileImageUrl")
        public var profileImageUrl: String?

        public init(channelId: String? = nil, channelUrl: String? = nil, displayName: String? = nil, profileImageUrl: String? = nil) {
            self.channelId = channelId
            self.channelUrl = channelUrl
            self.displayName = displayName
            self.profileImageUrl = profileImageUrl
        }
    }
}
