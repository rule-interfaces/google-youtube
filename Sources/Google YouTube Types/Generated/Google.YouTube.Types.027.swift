import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommentThreadSnippet: Hashable, Sendable, JSON.Coded {
        @Named("canReply")
        public var canReply: Bool?
        @Named("channelId")
        public var channelId: String?
        @Named("isPublic")
        public var isPublic: Bool?
        @Named("topLevelComment")
        public var topLevelComment: Google.YouTube.Comment?
        @Named("totalReplyCount")
        public var totalReplyCount: UInt32?
        @Named("videoId")
        public var videoId: String?

        public init(canReply: Bool? = nil, channelId: String? = nil, isPublic: Bool? = nil, topLevelComment: Google.YouTube.Comment? = nil, totalReplyCount: UInt32? = nil, videoId: String? = nil) {
            self.canReply = canReply
            self.channelId = channelId
            self.isPublic = isPublic
            self.topLevelComment = topLevelComment
            self.totalReplyCount = totalReplyCount
            self.videoId = videoId
        }
    }
}
