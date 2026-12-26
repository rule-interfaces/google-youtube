import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityContentDetailsSocial: Hashable, Sendable, JSON.Coded {
        public var author: String?
        @Named("imageUrl")
        public var imageUrl: String?
        @Named("referenceUrl")
        public var referenceUrl: String?
        @Named("resourceId")
        public var resourceId: Google.YouTube.ResourceId?
        public var type: Google.YouTube.ActivityContentDetailsSocial.TypeValue?

        public init(
            author: String? = nil,
            imageUrl: String? = nil,
            referenceUrl: String? = nil,
            resourceId: Google.YouTube.ResourceId? = nil,
            type: Google.YouTube.ActivityContentDetailsSocial.TypeValue? = nil
        ) {
            self.author = author
            self.imageUrl = imageUrl
            self.referenceUrl = referenceUrl
            self.resourceId = resourceId
            self.type = type
        }
    }
}

extension Google.YouTube.ActivityContentDetailsSocial.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unspecified": .unspecified
            case "googlePlus": .googlePlus
            case "facebook": .facebook
            case "twitter": .twitter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unspecified: "unspecified"
        case .googlePlus: "googlePlus"
        case .facebook: "facebook"
        case .twitter: "twitter"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ActivityContentDetailsSocial {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unspecified
        case googlePlus
        case facebook
        case twitter
        case other(String)
    }
}
