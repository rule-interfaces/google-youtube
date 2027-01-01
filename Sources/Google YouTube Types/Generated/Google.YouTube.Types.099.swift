import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionContentDetails: Hashable, Sendable, JSON.Coded {
        @Named("activityType")
        public var activityType: Google.YouTube.SubscriptionContentDetails.ActivityType?
        @Named("newItemCount")
        public var newItemCount: UInt32?
        @Named("totalItemCount")
        public var totalItemCount: UInt32?

        public init(activityType: Google.YouTube.SubscriptionContentDetails.ActivityType? = nil, newItemCount: UInt32? = nil, totalItemCount: UInt32? = nil) {
            self.activityType = activityType
            self.newItemCount = newItemCount
            self.totalItemCount = totalItemCount
        }
    }
}

extension Google.YouTube.SubscriptionContentDetails.ActivityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "subscriptionActivityTypeUnspecified": .subscriptionActivityTypeUnspecified
            case "all": .all
            case "uploads": .uploads
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subscriptionActivityTypeUnspecified: "subscriptionActivityTypeUnspecified"
        case .all: "all"
        case .uploads: "uploads"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.SubscriptionContentDetails {
    public enum ActivityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscriptionActivityTypeUnspecified
        case all
        case uploads
        case other(String)
    }
}
