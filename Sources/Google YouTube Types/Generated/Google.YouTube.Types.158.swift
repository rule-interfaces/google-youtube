public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelToStoreLinkDetails: Hashable, Sendable, JSON.Coded {
        @Named("billingDetails")
        public var billingDetails: Google.YouTube.ChannelToStoreLinkDetailsBillingDetails?
        @Named("merchantAffiliateProgramDetails")
        public var merchantAffiliateProgramDetails: Google.YouTube.ChannelToStoreLinkDetailsMerchantAffiliateProgramDetails?
        @Named("merchantId")
        public var merchantId: Coder::Coder.Text<UInt64>?
        @Named("storeName")
        public var storeName: String?
        @Named("storeUrl")
        public var storeUrl: String?

        public init(
            billingDetails: Google.YouTube.ChannelToStoreLinkDetailsBillingDetails? = nil,
            merchantAffiliateProgramDetails: Google.YouTube.ChannelToStoreLinkDetailsMerchantAffiliateProgramDetails? = nil,
            merchantId: Coder::Coder.Text<UInt64>? = nil,
            storeName: String? = nil,
            storeUrl: String? = nil
        ) {
            self.billingDetails = billingDetails
            self.merchantAffiliateProgramDetails = merchantAffiliateProgramDetails
            self.merchantId = merchantId
            self.storeName = storeName
            self.storeUrl = storeUrl
        }
    }
}
