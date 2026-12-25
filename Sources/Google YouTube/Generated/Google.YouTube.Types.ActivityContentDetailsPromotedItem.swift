import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityContentDetailsPromotedItem: Hashable, Sendable, JSON.Coded {
        @Named("adTag")
        public var adTag: String?
        @Named("creativeViewUrl")
        public var creativeViewUrl: String?
        @Named("clickTrackingUrl")
        public var clickTrackingUrl: String?
        @Named("videoId")
        public var videoId: String?
        @Named("descriptionText")
        public var descriptionText: String?
        @Named("destinationUrl")
        public var destinationUrl: String?
        @Named("ctaType")
        public var ctaType: Google.YouTube.ActivityContentDetailsPromotedItem.CtaType?
        @Named("forecastingUrl")
        public var forecastingUrl: [String]?
        @Named("customCtaButtonText")
        public var customCtaButtonText: String?
        @Named("impressionUrl")
        public var impressionUrl: [String]?

        public init(
            adTag: String? = nil,
            creativeViewUrl: String? = nil,
            clickTrackingUrl: String? = nil,
            videoId: String? = nil,
            descriptionText: String? = nil,
            destinationUrl: String? = nil,
            ctaType: Google.YouTube.ActivityContentDetailsPromotedItem.CtaType? = nil,
            forecastingUrl: [String]? = nil,
            customCtaButtonText: String? = nil,
            impressionUrl: [String]? = nil
        ) {
            self.adTag = adTag
            self.creativeViewUrl = creativeViewUrl
            self.clickTrackingUrl = clickTrackingUrl
            self.videoId = videoId
            self.descriptionText = descriptionText
            self.destinationUrl = destinationUrl
            self.ctaType = ctaType
            self.forecastingUrl = forecastingUrl
            self.customCtaButtonText = customCtaButtonText
            self.impressionUrl = impressionUrl
        }
    }
}

extension Google.YouTube.ActivityContentDetailsPromotedItem {
    public enum CtaType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case ctaTypeUnspecified
        case visitAdvertiserSite
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "ctaTypeUnspecified": .ctaTypeUnspecified
                case "visitAdvertiserSite": .visitAdvertiserSite
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .ctaTypeUnspecified: "ctaTypeUnspecified"
            case .visitAdvertiserSite: "visitAdvertiserSite"
            case .other(let value): value
            }
        }
    }
}
