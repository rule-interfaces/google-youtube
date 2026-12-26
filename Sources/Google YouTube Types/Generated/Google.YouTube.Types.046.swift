import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatMessageAuthorDetails: Hashable, Sendable, JSON.Coded {
        @Named("channelId")
        public var channelId: String?
        @Named("channelUrl")
        public var channelUrl: String?
        @Named("displayName")
        public var displayName: String?
        @Named("isChatModerator")
        public var isChatModerator: Bool?
        @Named("isChatOwner")
        public var isChatOwner: Bool?
        @Named("isChatSponsor")
        public var isChatSponsor: Bool?
        @Named("isVerified")
        public var isVerified: Bool?
        @Named("profileImageUrl")
        public var profileImageUrl: String?

        public init(
            channelId: String? = nil,
            channelUrl: String? = nil,
            displayName: String? = nil,
            isChatModerator: Bool? = nil,
            isChatOwner: Bool? = nil,
            isChatSponsor: Bool? = nil,
            isVerified: Bool? = nil,
            profileImageUrl: String? = nil
        ) {
            self.channelId = channelId
            self.channelUrl = channelUrl
            self.displayName = displayName
            self.isChatModerator = isChatModerator
            self.isChatOwner = isChatOwner
            self.isChatSponsor = isChatSponsor
            self.isVerified = isVerified
            self.profileImageUrl = profileImageUrl
        }
    }
}
