import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoContentDetails: Hashable, Sendable, JSON.Coded {
        public var caption: Google.YouTube.VideoContentDetails.Caption?
        @Named("contentRating")
        public var contentRating: Google.YouTube.ContentRating?
        @Named("countryRestriction")
        public var countryRestriction: Google.YouTube.AccessPolicy?
        public var definition: Google.YouTube.VideoContentDetails.Definition?
        public var dimension: String?
        public var duration: String?
        @Named("hasCustomThumbnail")
        public var hasCustomThumbnail: Bool?
        @Named("licensedContent")
        public var licensedContent: Bool?
        public var projection: Google.YouTube.VideoContentDetails.Projection?
        @Named("regionRestriction")
        public var regionRestriction: Google.YouTube.VideoContentDetailsRegionRestriction?

        @inline(never)
        public init(
            caption: Google.YouTube.VideoContentDetails.Caption? = nil,
            contentRating: Google.YouTube.ContentRating? = nil,
            countryRestriction: Google.YouTube.AccessPolicy? = nil,
            definition: Google.YouTube.VideoContentDetails.Definition? = nil,
            dimension: String? = nil,
            duration: String? = nil,
            hasCustomThumbnail: Bool? = nil,
            licensedContent: Bool? = nil,
            projection: Google.YouTube.VideoContentDetails.Projection? = nil,
            regionRestriction: Google.YouTube.VideoContentDetailsRegionRestriction? = nil
        ) {
            self.caption = caption
            self.contentRating = contentRating
            self.countryRestriction = countryRestriction
            self.definition = definition
            self.dimension = dimension
            self.duration = duration
            self.hasCustomThumbnail = hasCustomThumbnail
            self.licensedContent = licensedContent
            self.projection = projection
            self.regionRestriction = regionRestriction
        }
    }
}

extension Google.YouTube.VideoContentDetails.Caption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.VideoContentDetails.Definition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sd": .sd
            case "hd": .hd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sd: "sd"
        case .hd: "hd"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.VideoContentDetails.Projection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rectangular": .rectangular
            case "360": ._360
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rectangular: "rectangular"
        case ._360: "360"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.VideoContentDetails {
    public enum Caption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}

extension Google.YouTube.VideoContentDetails {
    public enum Definition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sd
        case hd
        case other(String)
    }
}

extension Google.YouTube.VideoContentDetails {
    public enum Projection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rectangular
        case _360
        case other(String)
    }
}
