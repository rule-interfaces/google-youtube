import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityContentDetailsPromotedItem: Hashable, Sendable, JSON.Coded {
        @Named("adTag")
        public var adTag: String?
        @Named("clickTrackingUrl")
        public var clickTrackingUrl: String?
        @Named("creativeViewUrl")
        public var creativeViewUrl: String?
        @Named("ctaType")
        public var ctaType: Google.YouTube.ActivityContentDetailsPromotedItem.CtaType?
        @Named("customCtaButtonText")
        public var customCtaButtonText: String?
        @Named("descriptionText")
        public var descriptionText: String?
        @Named("destinationUrl")
        public var destinationUrl: String?
        @Named("forecastingUrl")
        public var forecastingUrl: [String]?
        @Named("impressionUrl")
        public var impressionUrl: [String]?
        @Named("videoId")
        public var videoId: String?

        public init(
            adTag: String? = nil,
            clickTrackingUrl: String? = nil,
            creativeViewUrl: String? = nil,
            ctaType: Google.YouTube.ActivityContentDetailsPromotedItem.CtaType? = nil,
            customCtaButtonText: String? = nil,
            descriptionText: String? = nil,
            destinationUrl: String? = nil,
            forecastingUrl: [String]? = nil,
            impressionUrl: [String]? = nil,
            videoId: String? = nil
        ) {
            self.adTag = adTag
            self.clickTrackingUrl = clickTrackingUrl
            self.creativeViewUrl = creativeViewUrl
            self.ctaType = ctaType
            self.customCtaButtonText = customCtaButtonText
            self.descriptionText = descriptionText
            self.destinationUrl = destinationUrl
            self.forecastingUrl = forecastingUrl
            self.impressionUrl = impressionUrl
            self.videoId = videoId
        }
    }
}

extension Google.YouTube.ActivityContentDetailsPromotedItem.CtaType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ctaTypeUnspecified": .ctaTypeUnspecified
            case "visitAdvertiserSite": .visitAdvertiserSite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ctaTypeUnspecified: "ctaTypeUnspecified"
        case .visitAdvertiserSite: "visitAdvertiserSite"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ActivityContentDetailsPromotedItem {
    public enum CtaType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ctaTypeUnspecified
        case visitAdvertiserSite
        case other(String)
    }
}
