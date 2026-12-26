import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelToStoreLinkDetailsBillingDetails: Hashable, Sendable, JSON.Coded {
        @Named("billingStatus")
        public var billingStatus: Google.YouTube.ChannelToStoreLinkDetailsBillingDetails.BillingStatus?

        public init(billingStatus: Google.YouTube.ChannelToStoreLinkDetailsBillingDetails.BillingStatus? = nil) {
            self.billingStatus = billingStatus
        }
    }
}

extension Google.YouTube.ChannelToStoreLinkDetailsBillingDetails.BillingStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "billingStatusUnspecified": .billingStatusUnspecified
            case "billingStatusPending": .billingStatusPending
            case "billingStatusActive": .billingStatusActive
            case "billingStatusInactive": .billingStatusInactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billingStatusUnspecified: "billingStatusUnspecified"
        case .billingStatusPending: "billingStatusPending"
        case .billingStatusActive: "billingStatusActive"
        case .billingStatusInactive: "billingStatusInactive"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ChannelToStoreLinkDetailsBillingDetails {
    public enum BillingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billingStatusUnspecified
        case billingStatusPending
        case billingStatusActive
        case billingStatusInactive
        case other(String)
    }
}
