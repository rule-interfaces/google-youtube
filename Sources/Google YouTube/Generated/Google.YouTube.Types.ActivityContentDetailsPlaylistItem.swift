import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityContentDetailsPlaylistItem: Hashable, Sendable, JSON.Coded {
        @Named("resourceId")
        public var resourceId: Google.YouTube.ResourceId?
        @Named("playlistId")
        public var playlistId: String?
        @Named("playlistItemId")
        public var playlistItemId: String?

        public init(resourceId: Google.YouTube.ResourceId? = nil, playlistId: String? = nil, playlistItemId: String? = nil) {
            self.resourceId = resourceId
            self.playlistId = playlistId
            self.playlistItemId = playlistItemId
        }
    }
}
