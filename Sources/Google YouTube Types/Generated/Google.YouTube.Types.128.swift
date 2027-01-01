import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatchSettings: Hashable, Sendable, JSON.Coded {
        @Named("backgroundColor")
        public var backgroundColor: String?
        @Named("featuredPlaylistId")
        public var featuredPlaylistId: String?
        @Named("textColor")
        public var textColor: String?

        public init(backgroundColor: String? = nil, featuredPlaylistId: String? = nil, textColor: String? = nil) {
            self.backgroundColor = backgroundColor
            self.featuredPlaylistId = featuredPlaylistId
            self.textColor = textColor
        }
    }
}
