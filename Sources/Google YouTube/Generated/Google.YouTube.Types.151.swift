import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoStat: Hashable, Sendable, JSON.Coded {
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.VideoStatsContentDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.VideoStatsSnippet?
        public var statistics: Google.YouTube.VideoStatsStatistics?

        public init(
            contentDetails: Google.YouTube.VideoStatsContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            snippet: Google.YouTube.VideoStatsSnippet? = nil,
            statistics: Google.YouTube.VideoStatsStatistics? = nil
        ) {
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.snippet = snippet
            self.statistics = statistics
        }
    }
}
