import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistImageListResponse: Hashable, Sendable, JSON.Coded {
        @Named("pageInfo")
        public var pageInfo: Google.YouTube.PageInfo?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var items: [Google.YouTube.PlaylistImage]?
        public var kind: String?
        @Named("prevPageToken")
        public var prevPageToken: String?

        public init(pageInfo: Google.YouTube.PageInfo? = nil, nextPageToken: String? = nil, items: [Google.YouTube.PlaylistImage]? = nil, kind: String? = nil, prevPageToken: String? = nil) {
            self.pageInfo = pageInfo
            self.nextPageToken = nextPageToken
            self.items = items
            self.kind = kind
            self.prevPageToken = prevPageToken
        }
    }
}
