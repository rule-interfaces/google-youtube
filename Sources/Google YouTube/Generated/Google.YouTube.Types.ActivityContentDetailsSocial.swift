import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityContentDetailsSocial: Hashable, Sendable, JSON.Coded {
        @Named("imageUrl")
        public var imageUrl: String?
        @Named("referenceUrl")
        public var referenceUrl: String?
        public var author: String?
        public var type: Google.YouTube.ActivityContentDetailsSocial.TypeValue?
        @Named("resourceId")
        public var resourceId: Google.YouTube.ResourceId?

        public init(
            imageUrl: String? = nil,
            referenceUrl: String? = nil,
            author: String? = nil,
            type: Google.YouTube.ActivityContentDetailsSocial.TypeValue? = nil,
            resourceId: Google.YouTube.ResourceId? = nil
        ) {
            self.imageUrl = imageUrl
            self.referenceUrl = referenceUrl
            self.author = author
            self.type = type
            self.resourceId = resourceId
        }
    }
}

extension Google.YouTube.ActivityContentDetailsSocial {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case unspecified
        case googlePlus
        case facebook
        case twitter
        case other(String)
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
        public var rawValue: String {
            switch self {
            case .unspecified: "unspecified"
            case .googlePlus: "googlePlus"
            case .facebook: "facebook"
            case .twitter: "twitter"
            case .other(let value): value
            }
        }
    }
}
