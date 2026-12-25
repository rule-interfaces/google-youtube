import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveBroadcast: Hashable, Sendable, JSON.Coded {
        public var snippet: Google.YouTube.LiveBroadcastSnippet?
        public var status: Google.YouTube.LiveBroadcastStatus?
        public var statistics: Google.YouTube.LiveBroadcastStatistics?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.LiveBroadcastContentDetails?
        public var etag: String?
        public var id: String?
        @Named("monetizationDetails")
        public var monetizationDetails: Google.YouTube.LiveBroadcastMonetizationDetails?
        public var kind: String?

        public init(
            snippet: Google.YouTube.LiveBroadcastSnippet? = nil,
            status: Google.YouTube.LiveBroadcastStatus? = nil,
            statistics: Google.YouTube.LiveBroadcastStatistics? = nil,
            contentDetails: Google.YouTube.LiveBroadcastContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            monetizationDetails: Google.YouTube.LiveBroadcastMonetizationDetails? = nil,
            kind: String? = nil
        ) {
            self.snippet = snippet
            self.status = status
            self.statistics = statistics
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.monetizationDetails = monetizationDetails
            self.kind = kind
        }
    }
}
