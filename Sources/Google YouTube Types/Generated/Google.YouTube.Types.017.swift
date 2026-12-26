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
        public var favorites: String?
        public var likes: String?
        public var uploads: String?
        @Named("watchHistory")
        public var watchHistory: String?
        @Named("watchLater")
        public var watchLater: String?

        public init(favorites: String? = nil, likes: String? = nil, uploads: String? = nil, watchHistory: String? = nil, watchLater: String? = nil) {
            self.favorites = favorites
            self.likes = likes
            self.uploads = uploads
            self.watchHistory = watchHistory
            self.watchLater = watchLater
        }
    }
}
