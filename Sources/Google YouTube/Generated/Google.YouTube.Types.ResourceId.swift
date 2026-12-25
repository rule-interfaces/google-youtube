import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceId: Hashable, Sendable, JSON.Coded {
        @Named("channelId")
        public var channelId: String?
        @Named("playlistId")
        public var playlistId: String?
        public var kind: String?
        @Named("videoId")
        public var videoId: String?

        public init(channelId: String? = nil, playlistId: String? = nil, kind: String? = nil, videoId: String? = nil) {
            self.channelId = channelId
            self.playlistId = playlistId
            self.kind = kind
            self.videoId = videoId
        }
    }
}
