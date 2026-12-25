import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatMessageAuthorDetails: Hashable, Sendable, JSON.Coded {
        @Named("isChatModerator")
        public var isChatModerator: Bool?
        @Named("profileImageUrl")
        public var profileImageUrl: String?
        @Named("channelId")
        public var channelId: String?
        @Named("channelUrl")
        public var channelUrl: String?
        @Named("isVerified")
        public var isVerified: Bool?
        @Named("isChatOwner")
        public var isChatOwner: Bool?
        @Named("displayName")
        public var displayName: String?
        @Named("isChatSponsor")
        public var isChatSponsor: Bool?

        public init(
            isChatModerator: Bool? = nil,
            profileImageUrl: String? = nil,
            channelId: String? = nil,
            channelUrl: String? = nil,
            isVerified: Bool? = nil,
            isChatOwner: Bool? = nil,
            displayName: String? = nil,
            isChatSponsor: Bool? = nil
        ) {
            self.isChatModerator = isChatModerator
            self.profileImageUrl = profileImageUrl
            self.channelId = channelId
            self.channelUrl = channelUrl
            self.isVerified = isVerified
            self.isChatOwner = isChatOwner
            self.displayName = displayName
            self.isChatSponsor = isChatSponsor
        }
    }
}
