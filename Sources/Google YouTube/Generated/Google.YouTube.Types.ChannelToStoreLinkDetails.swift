import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelToStoreLinkDetails: Hashable, Sendable, JSON.Coded {
        @Named("merchantId")
        public var merchantId: String?
        @Named("billingDetails")
        public var billingDetails: Google.YouTube.ChannelToStoreLinkDetailsBillingDetails?
        @Named("merchantAffiliateProgramDetails")
        public var merchantAffiliateProgramDetails: Google.YouTube.ChannelToStoreLinkDetailsMerchantAffiliateProgramDetails?
        @Named("storeUrl")
        public var storeUrl: String?
        @Named("storeName")
        public var storeName: String?

        public init(
            merchantId: String? = nil,
            billingDetails: Google.YouTube.ChannelToStoreLinkDetailsBillingDetails? = nil,
            merchantAffiliateProgramDetails: Google.YouTube.ChannelToStoreLinkDetailsMerchantAffiliateProgramDetails? = nil,
            storeUrl: String? = nil,
            storeName: String? = nil
        ) {
            self.merchantId = merchantId
            self.billingDetails = billingDetails
            self.merchantAffiliateProgramDetails = merchantAffiliateProgramDetails
            self.storeUrl = storeUrl
            self.storeName = storeName
        }
    }
}
