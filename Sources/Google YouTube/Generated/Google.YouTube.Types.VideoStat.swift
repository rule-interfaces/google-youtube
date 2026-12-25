import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoStat: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        public var id: String?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.VideoStatsContentDetails?
        public var etag: String?
        public var snippet: Google.YouTube.VideoStatsSnippet?
        public var statistics: Google.YouTube.VideoStatsStatistics?

        public init(
            kind: String? = nil,
            id: String? = nil,
            contentDetails: Google.YouTube.VideoStatsContentDetails? = nil,
            etag: String? = nil,
            snippet: Google.YouTube.VideoStatsSnippet? = nil,
            statistics: Google.YouTube.VideoStatsStatistics? = nil
        ) {
            self.kind = kind
            self.id = id
            self.contentDetails = contentDetails
            self.etag = etag
            self.snippet = snippet
            self.statistics = statistics
        }
    }
}
