public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchGetStatsResponse: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var items: [Google.YouTube.VideoStat]?
        public var kind: String?

        public init(etag: String? = nil, items: [Google.YouTube.VideoStat]? = nil, kind: String? = nil) {
            self.etag = etag
            self.items = items
            self.kind = kind
        }
    }
}
