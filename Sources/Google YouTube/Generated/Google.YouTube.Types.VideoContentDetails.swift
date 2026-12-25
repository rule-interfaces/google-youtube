import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoContentDetails: Hashable, Sendable, JSON.Coded {
        @Named("regionRestriction")
        public var regionRestriction: Google.YouTube.VideoContentDetailsRegionRestriction?
        public var dimension: String?
        @Named("contentRating")
        public var contentRating: Google.YouTube.ContentRating?
        @Named("hasCustomThumbnail")
        public var hasCustomThumbnail: Bool?
        public var projection: Google.YouTube.VideoContentDetails.Projection?
        @Named("countryRestriction")
        public var countryRestriction: Google.YouTube.AccessPolicy?
        public var caption: Google.YouTube.VideoContentDetails.Caption?
        public var duration: String?
        public var definition: Google.YouTube.VideoContentDetails.Definition?
        @Named("licensedContent")
        public var licensedContent: Bool?

        public init(
            regionRestriction: Google.YouTube.VideoContentDetailsRegionRestriction? = nil,
            dimension: String? = nil,
            contentRating: Google.YouTube.ContentRating? = nil,
            hasCustomThumbnail: Bool? = nil,
            projection: Google.YouTube.VideoContentDetails.Projection? = nil,
            countryRestriction: Google.YouTube.AccessPolicy? = nil,
            caption: Google.YouTube.VideoContentDetails.Caption? = nil,
            duration: String? = nil,
            definition: Google.YouTube.VideoContentDetails.Definition? = nil,
            licensedContent: Bool? = nil
        ) {
            self.regionRestriction = regionRestriction
            self.dimension = dimension
            self.contentRating = contentRating
            self.hasCustomThumbnail = hasCustomThumbnail
            self.projection = projection
            self.countryRestriction = countryRestriction
            self.caption = caption
            self.duration = duration
            self.definition = definition
            self.licensedContent = licensedContent
        }
    }
}

extension Google.YouTube.VideoContentDetails {
    public enum Projection: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case rectangular
        case _360
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "rectangular": .rectangular
                case "360": ._360
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .rectangular: "rectangular"
            case ._360: "360"
            case .other(let value): value
            }
        }
    }
}

extension Google.YouTube.VideoContentDetails {
    public enum Caption: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case `true`
        case `false`
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "true": .`true`
                case "false": .`false`
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .`true`: "true"
            case .`false`: "false"
            case .other(let value): value
            }
        }
    }
}

extension Google.YouTube.VideoContentDetails {
    public enum Definition: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case sd
        case hd
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "sd": .sd
                case "hd": .hd
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .sd: "sd"
            case .hd: "hd"
            case .other(let value): value
            }
        }
    }
}
