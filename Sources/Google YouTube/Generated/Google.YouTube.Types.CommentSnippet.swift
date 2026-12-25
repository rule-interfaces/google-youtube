import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommentSnippet: Hashable, Sendable, JSON.Coded {
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("imageUrl")
        public var imageUrl: String?
        @Named("textOriginal")
        public var textOriginal: String?
        @Named("likeCount")
        public var likeCount: Int64?
        @Named("authorChannelUrl")
        public var authorChannelUrl: String?
        @Named("canRate")
        public var canRate: Bool?
        @Named("moderationStatus")
        public var moderationStatus: Google.YouTube.CommentSnippet.ModerationStatus?
        @Named("textDisplay")
        public var textDisplay: String?
        @Named("authorChannelId")
        public var authorChannelId: Google.YouTube.CommentSnippetAuthorChannelId?
        @Named("authorProfileImageUrl")
        public var authorProfileImageUrl: String?
        @Named("viewerRating")
        public var viewerRating: Google.YouTube.CommentSnippet.ViewerRating?
        @Named("videoId")
        public var videoId: String?
        @Named("channelId")
        public var channelId: String?
        @Named("authorDisplayName")
        public var authorDisplayName: String?
        @Named("parentId")
        public var parentId: String?
        @Named("publishedAt")
        public var publishedAt: String?

        public init(
            updatedAt: String? = nil,
            imageUrl: String? = nil,
            textOriginal: String? = nil,
            likeCount: Int64? = nil,
            authorChannelUrl: String? = nil,
            canRate: Bool? = nil,
            moderationStatus: Google.YouTube.CommentSnippet.ModerationStatus? = nil,
            textDisplay: String? = nil,
            authorChannelId: Google.YouTube.CommentSnippetAuthorChannelId? = nil,
            authorProfileImageUrl: String? = nil,
            viewerRating: Google.YouTube.CommentSnippet.ViewerRating? = nil,
            videoId: String? = nil,
            channelId: String? = nil,
            authorDisplayName: String? = nil,
            parentId: String? = nil,
            publishedAt: String? = nil
        ) {
            self.updatedAt = updatedAt
            self.imageUrl = imageUrl
            self.textOriginal = textOriginal
            self.likeCount = likeCount
            self.authorChannelUrl = authorChannelUrl
            self.canRate = canRate
            self.moderationStatus = moderationStatus
            self.textDisplay = textDisplay
            self.authorChannelId = authorChannelId
            self.authorProfileImageUrl = authorProfileImageUrl
            self.viewerRating = viewerRating
            self.videoId = videoId
            self.channelId = channelId
            self.authorDisplayName = authorDisplayName
            self.parentId = parentId
            self.publishedAt = publishedAt
        }
    }
}

extension Google.YouTube.CommentSnippet {
    public enum ModerationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case published
        case heldForReview
        case likelySpam
        case rejected
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "published": .published
                case "heldForReview": .heldForReview
                case "likelySpam": .likelySpam
                case "rejected": .rejected
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .published: "published"
            case .heldForReview: "heldForReview"
            case .likelySpam: "likelySpam"
            case .rejected: "rejected"
            case .other(let value): value
            }
        }
    }
}

extension Google.YouTube.CommentSnippet {
    public enum ViewerRating: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case like
        case dislike
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "like": .like
                case "dislike": .dislike
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .like: "like"
            case .dislike: "dislike"
            case .other(let value): value
            }
        }
    }
}
