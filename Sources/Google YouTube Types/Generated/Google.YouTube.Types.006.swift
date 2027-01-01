import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistImageSnippet: Hashable, Sendable, JSON.Coded {
        public var height: Int32?
        @Named("playlistId")
        public var playlistId: String?
        public var type: String?
        public var width: Int32?

        public init(height: Int32? = nil, playlistId: String? = nil, type: String? = nil, width: Int32? = nil) {
            self.height = height
            self.playlistId = playlistId
            self.type = type
            self.width = width
        }
    }
}
