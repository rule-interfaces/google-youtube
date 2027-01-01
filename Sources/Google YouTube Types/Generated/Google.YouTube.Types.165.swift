import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityContentDetails: Hashable, Sendable, JSON.Coded {
        public var bulletin: Google.YouTube.ActivityContentDetailsBulletin?
        @Named("channelItem")
        public var channelItem: Google.YouTube.ActivityContentDetailsChannelItem?
        public var comment: Google.YouTube.ActivityContentDetailsComment?
        @Named("playlistItem")
        public var playlistItem: Google.YouTube.ActivityContentDetailsPlaylistItem?
        @Named("promotedItem")
        public var promotedItem: Google.YouTube.ActivityContentDetailsPromotedItem?
        public var recommendation: Google.YouTube.ActivityContentDetailsRecommendation?
        public var social: Google.YouTube.ActivityContentDetailsSocial?
        public var subscription: Google.YouTube.ActivityContentDetailsSubscription?
        public var upload: Google.YouTube.ActivityContentDetailsUpload?

        @inline(never)
        public init(
            bulletin: Google.YouTube.ActivityContentDetailsBulletin? = nil,
            channelItem: Google.YouTube.ActivityContentDetailsChannelItem? = nil,
            comment: Google.YouTube.ActivityContentDetailsComment? = nil,
            playlistItem: Google.YouTube.ActivityContentDetailsPlaylistItem? = nil,
            promotedItem: Google.YouTube.ActivityContentDetailsPromotedItem? = nil,
            recommendation: Google.YouTube.ActivityContentDetailsRecommendation? = nil,
            social: Google.YouTube.ActivityContentDetailsSocial? = nil,
            subscription: Google.YouTube.ActivityContentDetailsSubscription? = nil,
            upload: Google.YouTube.ActivityContentDetailsUpload? = nil
        ) {
            self.bulletin = bulletin
            self.channelItem = channelItem
            self.comment = comment
            self.playlistItem = playlistItem
            self.promotedItem = promotedItem
            self.recommendation = recommendation
            self.social = social
            self.subscription = subscription
            self.upload = upload
        }
    }
}
