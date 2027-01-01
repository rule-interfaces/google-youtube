import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Playlist: Hashable, Sendable, JSON.Coded {
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.PlaylistContentDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var localizations: [String: Google.YouTube.PlaylistLocalization]?
        public var player: Google.YouTube.PlaylistPlayer?
        public var snippet: Google.YouTube.PlaylistSnippet?
        public var status: Google.YouTube.PlaylistStatus?

        @inline(never)
        public init(
            contentDetails: Google.YouTube.PlaylistContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            localizations: [String: Google.YouTube.PlaylistLocalization]? = nil,
            player: Google.YouTube.PlaylistPlayer? = nil,
            snippet: Google.YouTube.PlaylistSnippet? = nil,
            status: Google.YouTube.PlaylistStatus? = nil
        ) {
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.localizations = localizations
            self.player = player
            self.snippet = snippet
            self.status = status
        }
    }
}
