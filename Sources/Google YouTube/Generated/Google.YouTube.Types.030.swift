import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommentSnippet: Hashable, Sendable, JSON.Coded {
        @Named("authorChannelId")
        public var authorChannelId: Google.YouTube.CommentSnippetAuthorChannelId?
        @Named("authorChannelUrl")
        public var authorChannelUrl: String?
        @Named("authorDisplayName")
        public var authorDisplayName: String?
        @Named("authorProfileImageUrl")
        public var authorProfileImageUrl: String?
        @Named("canRate")
        public var canRate: Bool?
        @Named("channelId")
        public var channelId: String?
        @Named("imageUrl")
        public var imageUrl: String?
        @Named("likeCount")
        public var likeCount: Int64?
        @Named("moderationStatus")
        public var moderationStatus: Google.YouTube.CommentSnippet.ModerationStatus?
        @Named("parentId")
        public var parentId: String?
        @Named("publishedAt")
        public var publishedAt: String?
        @Named("textDisplay")
        public var textDisplay: String?
        @Named("textOriginal")
        public var textOriginal: String?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("videoId")
        public var videoId: String?
        @Named("viewerRating")
        public var viewerRating: Google.YouTube.CommentSnippet.ViewerRating?

        public init(
            authorChannelId: Google.YouTube.CommentSnippetAuthorChannelId? = nil,
            authorChannelUrl: String? = nil,
            authorDisplayName: String? = nil,
            authorProfileImageUrl: String? = nil,
            canRate: Bool? = nil,
            channelId: String? = nil,
            imageUrl: String? = nil,
            likeCount: Int64? = nil,
            moderationStatus: Google.YouTube.CommentSnippet.ModerationStatus? = nil,
            parentId: String? = nil,
            publishedAt: String? = nil,
            textDisplay: String? = nil,
            textOriginal: String? = nil,
            updatedAt: String? = nil,
            videoId: String? = nil,
            viewerRating: Google.YouTube.CommentSnippet.ViewerRating? = nil
        ) {
            self.authorChannelId = authorChannelId
            self.authorChannelUrl = authorChannelUrl
            self.authorDisplayName = authorDisplayName
            self.authorProfileImageUrl = authorProfileImageUrl
            self.canRate = canRate
            self.channelId = channelId
            self.imageUrl = imageUrl
            self.likeCount = likeCount
            self.moderationStatus = moderationStatus
            self.parentId = parentId
            self.publishedAt = publishedAt
            self.textDisplay = textDisplay
            self.textOriginal = textOriginal
            self.updatedAt = updatedAt
            self.videoId = videoId
            self.viewerRating = viewerRating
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
