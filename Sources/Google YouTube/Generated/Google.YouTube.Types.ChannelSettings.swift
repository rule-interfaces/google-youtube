import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelSettings: Hashable, Sendable, JSON.Coded {
        @Named("defaultTab")
        public var defaultTab: String?
        @Named("trackingAnalyticsAccountId")
        public var trackingAnalyticsAccountId: String?
        public var keywords: String?
        @Named("profileColor")
        public var profileColor: String?
        @Named("defaultLanguage")
        public var defaultLanguage: String?
        @Named("featuredChannelsTitle")
        public var featuredChannelsTitle: String?
        public var title: String?
        public var country: String?
        @Named("showBrowseView")
        public var showBrowseView: Bool?
        public var description: String?
        @Named("moderateComments")
        public var moderateComments: Bool?
        @Named("featuredChannelsUrls")
        public var featuredChannelsUrls: [String]?
        @Named("showRelatedChannels")
        public var showRelatedChannels: Bool?
        @Named("unsubscribedTrailer")
        public var unsubscribedTrailer: String?

        public init(
            defaultTab: String? = nil,
            trackingAnalyticsAccountId: String? = nil,
            keywords: String? = nil,
            profileColor: String? = nil,
            defaultLanguage: String? = nil,
            featuredChannelsTitle: String? = nil,
            title: String? = nil,
            country: String? = nil,
            showBrowseView: Bool? = nil,
            description: String? = nil,
            moderateComments: Bool? = nil,
            featuredChannelsUrls: [String]? = nil,
            showRelatedChannels: Bool? = nil,
            unsubscribedTrailer: String? = nil
        ) {
            self.defaultTab = defaultTab
            self.trackingAnalyticsAccountId = trackingAnalyticsAccountId
            self.keywords = keywords
            self.profileColor = profileColor
            self.defaultLanguage = defaultLanguage
            self.featuredChannelsTitle = featuredChannelsTitle
            self.title = title
            self.country = country
            self.showBrowseView = showBrowseView
            self.description = description
            self.moderateComments = moderateComments
            self.featuredChannelsUrls = featuredChannelsUrls
            self.showRelatedChannels = showRelatedChannels
            self.unsubscribedTrailer = unsubscribedTrailer
        }
    }
}
