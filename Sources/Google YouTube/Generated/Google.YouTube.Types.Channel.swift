import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Channel: Hashable, Sendable, JSON.Coded {
        @Named("auditDetails")
        public var auditDetails: Google.YouTube.ChannelAuditDetails?
        @Named("topicDetails")
        public var topicDetails: Google.YouTube.ChannelTopicDetails?
        public var id: String?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.ChannelContentDetails?
        public var kind: String?
        public var snippet: Google.YouTube.ChannelSnippet?
        @Named("conversionPings")
        public var conversionPings: Google.YouTube.ChannelConversionPings?
        public var statistics: Google.YouTube.ChannelStatistics?
        public var etag: String?
        public var localizations: [String: Google.YouTube.ChannelLocalization]?
        public var status: Google.YouTube.ChannelStatus?
        @Named("brandingSettings")
        public var brandingSettings: Google.YouTube.ChannelBrandingSettings?
        @Named("contentOwnerDetails")
        public var contentOwnerDetails: Google.YouTube.ChannelContentOwnerDetails?

        public init(
            auditDetails: Google.YouTube.ChannelAuditDetails? = nil,
            topicDetails: Google.YouTube.ChannelTopicDetails? = nil,
            id: String? = nil,
            contentDetails: Google.YouTube.ChannelContentDetails? = nil,
            kind: String? = nil,
            snippet: Google.YouTube.ChannelSnippet? = nil,
            conversionPings: Google.YouTube.ChannelConversionPings? = nil,
            statistics: Google.YouTube.ChannelStatistics? = nil,
            etag: String? = nil,
            localizations: [String: Google.YouTube.ChannelLocalization]? = nil,
            status: Google.YouTube.ChannelStatus? = nil,
            brandingSettings: Google.YouTube.ChannelBrandingSettings? = nil,
            contentOwnerDetails: Google.YouTube.ChannelContentOwnerDetails? = nil
        ) {
            self.auditDetails = auditDetails
            self.topicDetails = topicDetails
            self.id = id
            self.contentDetails = contentDetails
            self.kind = kind
            self.snippet = snippet
            self.conversionPings = conversionPings
            self.statistics = statistics
            self.etag = etag
            self.localizations = localizations
            self.status = status
            self.brandingSettings = brandingSettings
            self.contentOwnerDetails = contentOwnerDetails
        }
    }
}
