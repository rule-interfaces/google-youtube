import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelSection: Hashable, Sendable, JSON.Coded {
        public var localizations: [String: Google.YouTube.ChannelSectionLocalization]?
        public var snippet: Google.YouTube.ChannelSectionSnippet?
        public var kind: String?
        public var etag: String?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.ChannelSectionContentDetails?
        public var targeting: Google.YouTube.ChannelSectionTargeting?
        public var id: String?

        public init(
            localizations: [String: Google.YouTube.ChannelSectionLocalization]? = nil,
            snippet: Google.YouTube.ChannelSectionSnippet? = nil,
            kind: String? = nil,
            etag: String? = nil,
            contentDetails: Google.YouTube.ChannelSectionContentDetails? = nil,
            targeting: Google.YouTube.ChannelSectionTargeting? = nil,
            id: String? = nil
        ) {
            self.localizations = localizations
            self.snippet = snippet
            self.kind = kind
            self.etag = etag
            self.contentDetails = contentDetails
            self.targeting = targeting
            self.id = id
        }
    }
}
