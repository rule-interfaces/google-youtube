public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelToStoreLinkDetailsMerchantAffiliateProgramDetails: Hashable, Sendable, JSON.Coded {
        public var status: Google.YouTube.ChannelToStoreLinkDetailsMerchantAffiliateProgramDetails.Status?

        public init(status: Google.YouTube.ChannelToStoreLinkDetailsMerchantAffiliateProgramDetails.Status? = nil) {
            self.status = status
        }
    }
}

extension Google.YouTube.ChannelToStoreLinkDetailsMerchantAffiliateProgramDetails.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "merchantAffiliateProgramStatusUnspecified": .merchantAffiliateProgramStatusUnspecified
            case "merchantAffiliateProgramStatusEligible": .merchantAffiliateProgramStatusEligible
            case "merchantAffiliateProgramStatusActive": .merchantAffiliateProgramStatusActive
            case "merchantAffiliateProgramStatusPaused": .merchantAffiliateProgramStatusPaused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .merchantAffiliateProgramStatusUnspecified: "merchantAffiliateProgramStatusUnspecified"
        case .merchantAffiliateProgramStatusEligible: "merchantAffiliateProgramStatusEligible"
        case .merchantAffiliateProgramStatusActive: "merchantAffiliateProgramStatusActive"
        case .merchantAffiliateProgramStatusPaused: "merchantAffiliateProgramStatusPaused"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ChannelToStoreLinkDetailsMerchantAffiliateProgramDetails {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchantAffiliateProgramStatusUnspecified
        case merchantAffiliateProgramStatusEligible
        case merchantAffiliateProgramStatusActive
        case merchantAffiliateProgramStatusPaused
        case other(String)
    }
}
