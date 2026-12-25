import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelSection: Hashable, Sendable, JSON.Coded {
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.ChannelSectionContentDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var localizations: [String: Google.YouTube.ChannelSectionLocalization]?
        public var snippet: Google.YouTube.ChannelSectionSnippet?
        public var targeting: Google.YouTube.ChannelSectionTargeting?

        public init(
            contentDetails: Google.YouTube.ChannelSectionContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            localizations: [String: Google.YouTube.ChannelSectionLocalization]? = nil,
            snippet: Google.YouTube.ChannelSectionSnippet? = nil,
            targeting: Google.YouTube.ChannelSectionTargeting? = nil
        ) {
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.localizations = localizations
            self.snippet = snippet
            self.targeting = targeting
        }
    }
}
