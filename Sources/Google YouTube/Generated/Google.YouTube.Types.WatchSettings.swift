import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatchSettings: Hashable, Sendable, JSON.Coded {
        @Named("featuredPlaylistId")
        public var featuredPlaylistId: String?
        @Named("backgroundColor")
        public var backgroundColor: String?
        @Named("textColor")
        public var textColor: String?

        public init(featuredPlaylistId: String? = nil, backgroundColor: String? = nil, textColor: String? = nil) {
            self.featuredPlaylistId = featuredPlaylistId
            self.backgroundColor = backgroundColor
            self.textColor = textColor
        }
    }
}
