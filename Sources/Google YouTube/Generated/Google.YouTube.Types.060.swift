import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistImageListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Google.YouTube.PlaylistImage]?
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?
        @Named("prevPageToken")
        public var prevPageToken: String?

        public init(items: [Google.YouTube.PlaylistImage]? = nil, kind: String? = nil, nextPageToken: String? = nil, pageInfo: Google.YouTube.PageInfo? = nil, prevPageToken: String? = nil) {
            self.items = items
            self.kind = kind
            self.nextPageToken = nextPageToken
            self.pageInfo = pageInfo
            self.prevPageToken = prevPageToken
        }
    }
}
