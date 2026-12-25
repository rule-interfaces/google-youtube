public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelSectionContentDetails: Hashable, Sendable, JSON.Coded {
        public var channels: [String]?
        public var playlists: [String]?

        public init(channels: [String]? = nil, playlists: [String]? = nil) {
            self.channels = channels
            self.playlists = playlists
        }
    }
}

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelSectionLocalization: Hashable, Sendable, JSON.Coded {
        public var title: String?

        public init(title: String? = nil) {
            self.title = title
        }
    }
}
