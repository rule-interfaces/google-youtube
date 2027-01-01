import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatModeratorSnippet: Hashable, Sendable, JSON.Coded {
        @Named("liveChatId")
        public var liveChatId: String?
        @Named("moderatorDetails")
        public var moderatorDetails: Google.YouTube.ChannelProfileDetails?

        public init(liveChatId: String? = nil, moderatorDetails: Google.YouTube.ChannelProfileDetails? = nil) {
            self.liveChatId = liveChatId
            self.moderatorDetails = moderatorDetails
        }
    }
}
