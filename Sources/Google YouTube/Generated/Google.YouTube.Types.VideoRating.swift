import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoRating: Hashable, Sendable, JSON.Coded {
        @Named("videoId")
        public var videoId: String?
        public var rating: Google.YouTube.VideoRating.Rating?

        public init(videoId: String? = nil, rating: Google.YouTube.VideoRating.Rating? = nil) {
            self.videoId = videoId
            self.rating = rating
        }
    }
}

extension Google.YouTube.VideoRating {
    public enum Rating: Hashable, Sendable, JSON.Coded, RawRepresentable {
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
