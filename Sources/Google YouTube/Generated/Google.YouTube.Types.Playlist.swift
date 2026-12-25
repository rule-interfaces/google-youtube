import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Playlist: Hashable, Sendable, JSON.Coded {
        public var status: Google.YouTube.PlaylistStatus?
        public var localizations: [String: Google.YouTube.PlaylistLocalization]?
        public var snippet: Google.YouTube.PlaylistSnippet?
        public var kind: String?
        public var player: Google.YouTube.PlaylistPlayer?
        public var etag: String?
        public var id: String?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.PlaylistContentDetails?

        public init(
            status: Google.YouTube.PlaylistStatus? = nil,
            localizations: [String: Google.YouTube.PlaylistLocalization]? = nil,
            snippet: Google.YouTube.PlaylistSnippet? = nil,
            kind: String? = nil,
            player: Google.YouTube.PlaylistPlayer? = nil,
            etag: String? = nil,
            id: String? = nil,
            contentDetails: Google.YouTube.PlaylistContentDetails? = nil
        ) {
            self.status = status
            self.localizations = localizations
            self.snippet = snippet
            self.kind = kind
            self.player = player
            self.etag = etag
            self.id = id
            self.contentDetails = contentDetails
        }
    }
}
