import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageSettings: Hashable, Sendable, JSON.Coded {
        @Named("bannerMobileMediumHdImageUrl")
        public var bannerMobileMediumHdImageUrl: String?
        @Named("bannerMobileImageUrl")
        public var bannerMobileImageUrl: String?
        @Named("trackingImageUrl")
        public var trackingImageUrl: String?
        @Named("bannerTvHighImageUrl")
        public var bannerTvHighImageUrl: String?
        @Named("bannerMobileExtraHdImageUrl")
        public var bannerMobileExtraHdImageUrl: String?
        @Named("smallBrandedBannerImageUrl")
        public var smallBrandedBannerImageUrl: Google.YouTube.LocalizedProperty?
        @Named("bannerImageUrl")
        public var bannerImageUrl: String?
        @Named("bannerTabletImageUrl")
        public var bannerTabletImageUrl: String?
        @Named("bannerMobileHdImageUrl")
        public var bannerMobileHdImageUrl: String?
        @Named("bannerTvMediumImageUrl")
        public var bannerTvMediumImageUrl: String?
        @Named("largeBrandedBannerImageImapScript")
        public var largeBrandedBannerImageImapScript: Google.YouTube.LocalizedProperty?
        @Named("backgroundImageUrl")
        public var backgroundImageUrl: Google.YouTube.LocalizedProperty?
        @Named("bannerTabletLowImageUrl")
        public var bannerTabletLowImageUrl: String?
        @Named("smallBrandedBannerImageImapScript")
        public var smallBrandedBannerImageImapScript: Google.YouTube.LocalizedProperty?
        @Named("bannerTvImageUrl")
        public var bannerTvImageUrl: String?
        @Named("bannerTabletExtraHdImageUrl")
        public var bannerTabletExtraHdImageUrl: String?
        @Named("largeBrandedBannerImageUrl")
        public var largeBrandedBannerImageUrl: Google.YouTube.LocalizedProperty?
        @Named("bannerMobileLowImageUrl")
        public var bannerMobileLowImageUrl: String?
        @Named("bannerTvLowImageUrl")
        public var bannerTvLowImageUrl: String?
        @Named("bannerTabletHdImageUrl")
        public var bannerTabletHdImageUrl: String?
        @Named("watchIconImageUrl")
        public var watchIconImageUrl: String?
        @Named("bannerExternalUrl")
        public var bannerExternalUrl: String?

        public init(
            bannerMobileMediumHdImageUrl: String? = nil,
            bannerMobileImageUrl: String? = nil,
            trackingImageUrl: String? = nil,
            bannerTvHighImageUrl: String? = nil,
            bannerMobileExtraHdImageUrl: String? = nil,
            smallBrandedBannerImageUrl: Google.YouTube.LocalizedProperty? = nil,
            bannerImageUrl: String? = nil,
            bannerTabletImageUrl: String? = nil,
            bannerMobileHdImageUrl: String? = nil,
            bannerTvMediumImageUrl: String? = nil,
            largeBrandedBannerImageImapScript: Google.YouTube.LocalizedProperty? = nil,
            backgroundImageUrl: Google.YouTube.LocalizedProperty? = nil,
            bannerTabletLowImageUrl: String? = nil,
            smallBrandedBannerImageImapScript: Google.YouTube.LocalizedProperty? = nil,
            bannerTvImageUrl: String? = nil,
            bannerTabletExtraHdImageUrl: String? = nil,
            largeBrandedBannerImageUrl: Google.YouTube.LocalizedProperty? = nil,
            bannerMobileLowImageUrl: String? = nil,
            bannerTvLowImageUrl: String? = nil,
            bannerTabletHdImageUrl: String? = nil,
            watchIconImageUrl: String? = nil,
            bannerExternalUrl: String? = nil
        ) {
            self.bannerMobileMediumHdImageUrl = bannerMobileMediumHdImageUrl
            self.bannerMobileImageUrl = bannerMobileImageUrl
            self.trackingImageUrl = trackingImageUrl
            self.bannerTvHighImageUrl = bannerTvHighImageUrl
            self.bannerMobileExtraHdImageUrl = bannerMobileExtraHdImageUrl
            self.smallBrandedBannerImageUrl = smallBrandedBannerImageUrl
            self.bannerImageUrl = bannerImageUrl
            self.bannerTabletImageUrl = bannerTabletImageUrl
            self.bannerMobileHdImageUrl = bannerMobileHdImageUrl
            self.bannerTvMediumImageUrl = bannerTvMediumImageUrl
            self.largeBrandedBannerImageImapScript = largeBrandedBannerImageImapScript
            self.backgroundImageUrl = backgroundImageUrl
            self.bannerTabletLowImageUrl = bannerTabletLowImageUrl
            self.smallBrandedBannerImageImapScript = smallBrandedBannerImageImapScript
            self.bannerTvImageUrl = bannerTvImageUrl
            self.bannerTabletExtraHdImageUrl = bannerTabletExtraHdImageUrl
            self.largeBrandedBannerImageUrl = largeBrandedBannerImageUrl
            self.bannerMobileLowImageUrl = bannerMobileLowImageUrl
            self.bannerTvLowImageUrl = bannerTvLowImageUrl
            self.bannerTabletHdImageUrl = bannerTabletHdImageUrl
            self.watchIconImageUrl = watchIconImageUrl
            self.bannerExternalUrl = bannerExternalUrl
        }
    }
}
