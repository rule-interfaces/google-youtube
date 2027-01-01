import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoAgeGating: Hashable, Sendable, JSON.Coded {
        @Named("alcoholContent")
        public var alcoholContent: Bool?
        public var restricted: Bool?
        @Named("videoGameRating")
        public var videoGameRating: Google.YouTube.VideoAgeGating.VideoGameRating?

        public init(alcoholContent: Bool? = nil, restricted: Bool? = nil, videoGameRating: Google.YouTube.VideoAgeGating.VideoGameRating? = nil) {
            self.alcoholContent = alcoholContent
            self.restricted = restricted
            self.videoGameRating = videoGameRating
        }
    }
}

extension Google.YouTube.VideoAgeGating.VideoGameRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "anyone": .anyone
            case "m15Plus": .m15Plus
            case "m16Plus": .m16Plus
            case "m17Plus": .m17Plus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anyone: "anyone"
        case .m15Plus: "m15Plus"
        case .m16Plus: "m16Plus"
        case .m17Plus: "m17Plus"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.VideoAgeGating {
    public enum VideoGameRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anyone
        case m15Plus
        case m16Plus
        case m17Plus
        case other(String)
    }
}
