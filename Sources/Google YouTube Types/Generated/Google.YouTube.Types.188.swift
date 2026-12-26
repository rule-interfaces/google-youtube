import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityContentDetailsRecommendation: Hashable, Sendable, JSON.Coded {
        public var reason: Google.YouTube.ActivityContentDetailsRecommendation.Reason?
        @Named("resourceId")
        public var resourceId: Google.YouTube.ResourceId?
        @Named("seedResourceId")
        public var seedResourceId: Google.YouTube.ResourceId?

        public init(reason: Google.YouTube.ActivityContentDetailsRecommendation.Reason? = nil, resourceId: Google.YouTube.ResourceId? = nil, seedResourceId: Google.YouTube.ResourceId? = nil) {
            self.reason = reason
            self.resourceId = resourceId
            self.seedResourceId = seedResourceId
        }
    }
}

extension Google.YouTube.ActivityContentDetailsRecommendation.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "reasonUnspecified": .reasonUnspecified
            case "videoWatched": .videoWatched
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reasonUnspecified: "reasonUnspecified"
        case .videoWatched: "videoWatched"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ActivityContentDetailsRecommendation {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reasonUnspecified
        case videoWatched
        case other(String)
    }
}
