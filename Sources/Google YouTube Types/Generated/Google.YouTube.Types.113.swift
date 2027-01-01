import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoRating: Hashable, Sendable, JSON.Coded {
        public var rating: Google.YouTube.VideoRating.Rating?
        @Named("videoId")
        public var videoId: String?

        public init(rating: Google.YouTube.VideoRating.Rating? = nil, videoId: String? = nil) {
            self.rating = rating
            self.videoId = videoId
        }
    }
}

extension Google.YouTube.VideoRating.Rating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "like": .like
            case "dislike": .dislike
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .like: "like"
        case .dislike: "dislike"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.VideoRating {
    public enum Rating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case like
        case dislike
        case other(String)
    }
}
