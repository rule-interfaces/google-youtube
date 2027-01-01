import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Channel: Hashable, Sendable, JSON.Coded {
        @Named("auditDetails")
        public var auditDetails: Google.YouTube.ChannelAuditDetails?
        @Named("brandingSettings")
        public var brandingSettings: Google.YouTube.ChannelBrandingSettings?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.ChannelContentDetails?
        @Named("contentOwnerDetails")
        public var contentOwnerDetails: Google.YouTube.ChannelContentOwnerDetails?
        @Named("conversionPings")
        public var conversionPings: Google.YouTube.ChannelConversionPings?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var localizations: [String: Google.YouTube.ChannelLocalization]?
        public var snippet: Google.YouTube.ChannelSnippet?
        public var statistics: Google.YouTube.ChannelStatistics?
        public var status: Google.YouTube.ChannelStatus?
        @Named("topicDetails")
        public var topicDetails: Google.YouTube.ChannelTopicDetails?

        @inline(never)
        public init(
            auditDetails: Google.YouTube.ChannelAuditDetails? = nil,
            brandingSettings: Google.YouTube.ChannelBrandingSettings? = nil,
            contentDetails: Google.YouTube.ChannelContentDetails? = nil,
            contentOwnerDetails: Google.YouTube.ChannelContentOwnerDetails? = nil,
            conversionPings: Google.YouTube.ChannelConversionPings? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            localizations: [String: Google.YouTube.ChannelLocalization]? = nil,
            snippet: Google.YouTube.ChannelSnippet? = nil,
            statistics: Google.YouTube.ChannelStatistics? = nil,
            status: Google.YouTube.ChannelStatus? = nil,
            topicDetails: Google.YouTube.ChannelTopicDetails? = nil
        ) {
            self.auditDetails = auditDetails
            self.brandingSettings = brandingSettings
            self.contentDetails = contentDetails
            self.contentOwnerDetails = contentOwnerDetails
            self.conversionPings = conversionPings
            self.etag = etag
            self.id = id
            self.kind = kind
            self.localizations = localizations
            self.snippet = snippet
            self.statistics = statistics
            self.status = status
            self.topicDetails = topicDetails
        }
    }
}
