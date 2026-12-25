import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityContentDetails: Hashable, Sendable, JSON.Coded {
        public var comment: Google.YouTube.ActivityContentDetailsComment?
        public var bulletin: Google.YouTube.ActivityContentDetailsBulletin?
        @Named("playlistItem")
        public var playlistItem: Google.YouTube.ActivityContentDetailsPlaylistItem?
        public var recommendation: Google.YouTube.ActivityContentDetailsRecommendation?
        public var upload: Google.YouTube.ActivityContentDetailsUpload?
        @Named("promotedItem")
        public var promotedItem: Google.YouTube.ActivityContentDetailsPromotedItem?
        public var subscription: Google.YouTube.ActivityContentDetailsSubscription?
        public var social: Google.YouTube.ActivityContentDetailsSocial?
        @Named("channelItem")
        public var channelItem: Google.YouTube.ActivityContentDetailsChannelItem?

        public init(
            comment: Google.YouTube.ActivityContentDetailsComment? = nil,
            bulletin: Google.YouTube.ActivityContentDetailsBulletin? = nil,
            playlistItem: Google.YouTube.ActivityContentDetailsPlaylistItem? = nil,
            recommendation: Google.YouTube.ActivityContentDetailsRecommendation? = nil,
            upload: Google.YouTube.ActivityContentDetailsUpload? = nil,
            promotedItem: Google.YouTube.ActivityContentDetailsPromotedItem? = nil,
            subscription: Google.YouTube.ActivityContentDetailsSubscription? = nil,
            social: Google.YouTube.ActivityContentDetailsSocial? = nil,
            channelItem: Google.YouTube.ActivityContentDetailsChannelItem? = nil
        ) {
            self.comment = comment
            self.bulletin = bulletin
            self.playlistItem = playlistItem
            self.recommendation = recommendation
            self.upload = upload
            self.promotedItem = promotedItem
            self.subscription = subscription
            self.social = social
            self.channelItem = channelItem
        }
    }
}
