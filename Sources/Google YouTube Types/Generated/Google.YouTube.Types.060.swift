import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveBroadcast: Hashable, Sendable, JSON.Coded {
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.LiveBroadcastContentDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        @Named("monetizationDetails")
        public var monetizationDetails: Google.YouTube.LiveBroadcastMonetizationDetails?
        public var snippet: Google.YouTube.LiveBroadcastSnippet?
        public var statistics: Google.YouTube.LiveBroadcastStatistics?
        public var status: Google.YouTube.LiveBroadcastStatus?

        @inline(never)
        public init(
            contentDetails: Google.YouTube.LiveBroadcastContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            monetizationDetails: Google.YouTube.LiveBroadcastMonetizationDetails? = nil,
            snippet: Google.YouTube.LiveBroadcastSnippet? = nil,
            statistics: Google.YouTube.LiveBroadcastStatistics? = nil,
            status: Google.YouTube.LiveBroadcastStatus? = nil
        ) {
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.monetizationDetails = monetizationDetails
            self.snippet = snippet
            self.statistics = statistics
            self.status = status
        }
    }
}
