import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityContentDetailsPlaylistItem: Hashable, Sendable, JSON.Coded {
        @Named("playlistId")
        public var playlistId: String?
        @Named("playlistItemId")
        public var playlistItemId: String?
        @Named("resourceId")
        public var resourceId: Google.YouTube.ResourceId?

        public init(playlistId: String? = nil, playlistItemId: String? = nil, resourceId: Google.YouTube.ResourceId? = nil) {
            self.playlistId = playlistId
            self.playlistItemId = playlistItemId
            self.resourceId = resourceId
        }
    }
}
