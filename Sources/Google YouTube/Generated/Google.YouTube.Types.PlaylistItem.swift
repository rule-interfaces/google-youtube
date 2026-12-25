import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistItem: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: Google.YouTube.PlaylistItemStatus?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.PlaylistItemContentDetails?
        public var kind: String?
        public var snippet: Google.YouTube.PlaylistItemSnippet?
        public var etag: String?

        public init(
            id: String? = nil,
            status: Google.YouTube.PlaylistItemStatus? = nil,
            contentDetails: Google.YouTube.PlaylistItemContentDetails? = nil,
            kind: String? = nil,
            snippet: Google.YouTube.PlaylistItemSnippet? = nil,
            etag: String? = nil
        ) {
            self.id = id
            self.status = status
            self.contentDetails = contentDetails
            self.kind = kind
            self.snippet = snippet
            self.etag = etag
        }
    }
}
