import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistImageSnippet: Hashable, Sendable, JSON.Coded {
        public var type: String?
        @Named("playlistId")
        public var playlistId: String?
        public var height: Int64?
        public var width: Int64?

        public init(type: String? = nil, playlistId: String? = nil, height: Int64? = nil, width: Int64? = nil) {
            self.type = type
            self.playlistId = playlistId
            self.height = height
            self.width = width
        }
    }
}
