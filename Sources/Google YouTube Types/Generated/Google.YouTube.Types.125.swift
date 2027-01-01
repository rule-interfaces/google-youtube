import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelSettings: Hashable, Sendable, JSON.Coded {
        public var country: String?
        @Named("defaultLanguage")
        public var defaultLanguage: String?
        @Named("defaultTab")
        public var defaultTab: String?
        public var description: String?
        @Named("featuredChannelsTitle")
        public var featuredChannelsTitle: String?
        @Named("featuredChannelsUrls")
        public var featuredChannelsUrls: [String]?
        public var keywords: String?
        @Named("moderateComments")
        public var moderateComments: Bool?
        @Named("profileColor")
        public var profileColor: String?
        @Named("showBrowseView")
        public var showBrowseView: Bool?
        @Named("showRelatedChannels")
        public var showRelatedChannels: Bool?
        public var title: String?
        @Named("trackingAnalyticsAccountId")
        public var trackingAnalyticsAccountId: String?
        @Named("unsubscribedTrailer")
        public var unsubscribedTrailer: String?

        public init(
            country: String? = nil,
            defaultLanguage: String? = nil,
            defaultTab: String? = nil,
            description: String? = nil,
            featuredChannelsTitle: String? = nil,
            featuredChannelsUrls: [String]? = nil,
            keywords: String? = nil,
            moderateComments: Bool? = nil,
            profileColor: String? = nil,
            showBrowseView: Bool? = nil,
            showRelatedChannels: Bool? = nil,
            title: String? = nil,
            trackingAnalyticsAccountId: String? = nil,
            unsubscribedTrailer: String? = nil
        ) {
            self.country = country
            self.defaultLanguage = defaultLanguage
            self.defaultTab = defaultTab
            self.description = description
            self.featuredChannelsTitle = featuredChannelsTitle
            self.featuredChannelsUrls = featuredChannelsUrls
            self.keywords = keywords
            self.moderateComments = moderateComments
            self.profileColor = profileColor
            self.showBrowseView = showBrowseView
            self.showRelatedChannels = showRelatedChannels
            self.title = title
            self.trackingAnalyticsAccountId = trackingAnalyticsAccountId
            self.unsubscribedTrailer = unsubscribedTrailer
        }
    }
}
