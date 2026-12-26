import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceId: Hashable, Sendable, JSON.Coded {
        @Named("channelId")
        public var channelId: String?
        public var kind: String?
        @Named("playlistId")
        public var playlistId: String?
        @Named("videoId")
        public var videoId: String?

        public init(channelId: String? = nil, kind: String? = nil, playlistId: String? = nil, videoId: String? = nil) {
            self.channelId = channelId
            self.kind = kind
            self.playlistId = playlistId
            self.videoId = videoId
        }
    }
}
