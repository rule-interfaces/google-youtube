public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchGetStatsResponse: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        public var etag: String?
        public var items: [Google.YouTube.VideoStat]?

        public init(kind: String? = nil, etag: String? = nil, items: [Google.YouTube.VideoStat]? = nil) {
            self.kind = kind
            self.etag = etag
            self.items = items
        }
    }
}
