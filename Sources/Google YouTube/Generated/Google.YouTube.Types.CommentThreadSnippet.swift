import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommentThreadSnippet: Hashable, Sendable, JSON.Coded {
        @Named("channelId")
        public var channelId: String?
        @Named("isPublic")
        public var isPublic: Bool?
        @Named("canReply")
        public var canReply: Bool?
        @Named("topLevelComment")
        public var topLevelComment: Google.YouTube.Comment?
        @Named("totalReplyCount")
        public var totalReplyCount: Int64?
        @Named("videoId")
        public var videoId: String?

        public init(channelId: String? = nil, isPublic: Bool? = nil, canReply: Bool? = nil, topLevelComment: Google.YouTube.Comment? = nil, totalReplyCount: Int64? = nil, videoId: String? = nil) {
            self.channelId = channelId
            self.isPublic = isPublic
            self.canReply = canReply
            self.topLevelComment = topLevelComment
            self.totalReplyCount = totalReplyCount
            self.videoId = videoId
        }
    }
}
