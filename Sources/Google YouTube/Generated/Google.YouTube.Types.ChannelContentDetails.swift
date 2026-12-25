import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelContentDetails: Hashable, Sendable, JSON.Coded {
        @Named("relatedPlaylists")
        public var relatedPlaylists: Google.YouTube.ChannelContentDetails.RelatedPlaylists?

        public init(relatedPlaylists: Google.YouTube.ChannelContentDetails.RelatedPlaylists? = nil) {
            self.relatedPlaylists = relatedPlaylists
        }
    }
}

extension Google.YouTube.ChannelContentDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedPlaylists: Hashable, Sendable, JSON.Coded {
        @Named("watchHistory")
        public var watchHistory: String?
        public var uploads: String?
        public var likes: String?
        public var favorites: String?
        @Named("watchLater")
        public var watchLater: String?

        public init(watchHistory: String? = nil, uploads: String? = nil, likes: String? = nil, favorites: String? = nil, watchLater: String? = nil) {
            self.watchHistory = watchHistory
            self.uploads = uploads
            self.likes = likes
            self.favorites = favorites
            self.watchLater = watchLater
        }
    }
}
