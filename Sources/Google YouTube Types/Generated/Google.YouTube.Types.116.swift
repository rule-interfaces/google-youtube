import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageSettings: Hashable, Sendable, JSON.Coded {
        @Named("backgroundImageUrl")
        public var backgroundImageUrl: Google.YouTube.LocalizedProperty?
        @Named("bannerExternalUrl")
        public var bannerExternalUrl: String?
        @Named("bannerImageUrl")
        public var bannerImageUrl: String?
        @Named("bannerMobileExtraHdImageUrl")
        public var bannerMobileExtraHdImageUrl: String?
        @Named("bannerMobileHdImageUrl")
        public var bannerMobileHdImageUrl: String?
        @Named("bannerMobileImageUrl")
        public var bannerMobileImageUrl: String?
        @Named("bannerMobileLowImageUrl")
        public var bannerMobileLowImageUrl: String?
        @Named("bannerMobileMediumHdImageUrl")
        public var bannerMobileMediumHdImageUrl: String?
        @Named("bannerTabletExtraHdImageUrl")
        public var bannerTabletExtraHdImageUrl: String?
        @Named("bannerTabletHdImageUrl")
        public var bannerTabletHdImageUrl: String?
        @Named("bannerTabletImageUrl")
        public var bannerTabletImageUrl: String?
        @Named("bannerTabletLowImageUrl")
        public var bannerTabletLowImageUrl: String?
        @Named("bannerTvHighImageUrl")
        public var bannerTvHighImageUrl: String?
        @Named("bannerTvImageUrl")
        public var bannerTvImageUrl: String?
        @Named("bannerTvLowImageUrl")
        public var bannerTvLowImageUrl: String?
        @Named("bannerTvMediumImageUrl")
        public var bannerTvMediumImageUrl: String?
        @Named("largeBrandedBannerImageImapScript")
        public var largeBrandedBannerImageImapScript: Google.YouTube.LocalizedProperty?
        @Named("largeBrandedBannerImageUrl")
        public var largeBrandedBannerImageUrl: Google.YouTube.LocalizedProperty?
        @Named("smallBrandedBannerImageImapScript")
        public var smallBrandedBannerImageImapScript: Google.YouTube.LocalizedProperty?
        @Named("smallBrandedBannerImageUrl")
        public var smallBrandedBannerImageUrl: Google.YouTube.LocalizedProperty?
        @Named("trackingImageUrl")
        public var trackingImageUrl: String?
        @Named("watchIconImageUrl")
        public var watchIconImageUrl: String?

        public init(
            backgroundImageUrl: Google.YouTube.LocalizedProperty? = nil,
            bannerExternalUrl: String? = nil,
            bannerImageUrl: String? = nil,
            bannerMobileExtraHdImageUrl: String? = nil,
            bannerMobileHdImageUrl: String? = nil,
            bannerMobileImageUrl: String? = nil,
            bannerMobileLowImageUrl: String? = nil,
            bannerMobileMediumHdImageUrl: String? = nil,
            bannerTabletExtraHdImageUrl: String? = nil,
            bannerTabletHdImageUrl: String? = nil,
            bannerTabletImageUrl: String? = nil,
            bannerTabletLowImageUrl: String? = nil,
            bannerTvHighImageUrl: String? = nil,
            bannerTvImageUrl: String? = nil,
            bannerTvLowImageUrl: String? = nil,
            bannerTvMediumImageUrl: String? = nil,
            largeBrandedBannerImageImapScript: Google.YouTube.LocalizedProperty? = nil,
            largeBrandedBannerImageUrl: Google.YouTube.LocalizedProperty? = nil,
            smallBrandedBannerImageImapScript: Google.YouTube.LocalizedProperty? = nil,
            smallBrandedBannerImageUrl: Google.YouTube.LocalizedProperty? = nil,
            trackingImageUrl: String? = nil,
            watchIconImageUrl: String? = nil
        ) {
            self.backgroundImageUrl = backgroundImageUrl
            self.bannerExternalUrl = bannerExternalUrl
            self.bannerImageUrl = bannerImageUrl
            self.bannerMobileExtraHdImageUrl = bannerMobileExtraHdImageUrl
            self.bannerMobileHdImageUrl = bannerMobileHdImageUrl
            self.bannerMobileImageUrl = bannerMobileImageUrl
            self.bannerMobileLowImageUrl = bannerMobileLowImageUrl
            self.bannerMobileMediumHdImageUrl = bannerMobileMediumHdImageUrl
            self.bannerTabletExtraHdImageUrl = bannerTabletExtraHdImageUrl
            self.bannerTabletHdImageUrl = bannerTabletHdImageUrl
            self.bannerTabletImageUrl = bannerTabletImageUrl
            self.bannerTabletLowImageUrl = bannerTabletLowImageUrl
            self.bannerTvHighImageUrl = bannerTvHighImageUrl
            self.bannerTvImageUrl = bannerTvImageUrl
            self.bannerTvLowImageUrl = bannerTvLowImageUrl
            self.bannerTvMediumImageUrl = bannerTvMediumImageUrl
            self.largeBrandedBannerImageImapScript = largeBrandedBannerImageImapScript
            self.largeBrandedBannerImageUrl = largeBrandedBannerImageUrl
            self.smallBrandedBannerImageImapScript = smallBrandedBannerImageImapScript
            self.smallBrandedBannerImageUrl = smallBrandedBannerImageUrl
            self.trackingImageUrl = trackingImageUrl
            self.watchIconImageUrl = watchIconImageUrl
        }
    }
}
