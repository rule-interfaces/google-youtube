public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelSectionContentDetails: Hashable, Sendable, JSON.Coded {
        public var playlists: [String]?
        public var channels: [String]?

        public init(playlists: [String]? = nil, channels: [String]? = nil) {
            self.playlists = playlists
            self.channels = channels
        }
    }
}
