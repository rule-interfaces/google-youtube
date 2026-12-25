import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionContentDetails: Hashable, Sendable, JSON.Coded {
        @Named("newItemCount")
        public var newItemCount: Int64?
        @Named("totalItemCount")
        public var totalItemCount: Int64?
        @Named("activityType")
        public var activityType: Google.YouTube.SubscriptionContentDetails.ActivityType?

        public init(newItemCount: Int64? = nil, totalItemCount: Int64? = nil, activityType: Google.YouTube.SubscriptionContentDetails.ActivityType? = nil) {
            self.newItemCount = newItemCount
            self.totalItemCount = totalItemCount
            self.activityType = activityType
        }
    }
}

extension Google.YouTube.SubscriptionContentDetails {
    public enum ActivityType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case subscriptionActivityTypeUnspecified
        case all
        case uploads
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "subscriptionActivityTypeUnspecified": .subscriptionActivityTypeUnspecified
                case "all": .all
                case "uploads": .uploads
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .subscriptionActivityTypeUnspecified: "subscriptionActivityTypeUnspecified"
            case .all: "all"
            case .uploads: "uploads"
            case .other(let value): value
            }
        }
    }
}
