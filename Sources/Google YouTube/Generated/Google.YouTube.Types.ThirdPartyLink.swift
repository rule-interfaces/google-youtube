import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartyLink: Hashable, Sendable, JSON.Coded {
        public var status: Google.YouTube.ThirdPartyLinkStatus?
        @Named("linkingToken")
        public var linkingToken: String?
        public var kind: String?
        public var etag: String?
        public var snippet: Google.YouTube.ThirdPartyLinkSnippet?

        public init(status: Google.YouTube.ThirdPartyLinkStatus? = nil, linkingToken: String? = nil, kind: String? = nil, etag: String? = nil, snippet: Google.YouTube.ThirdPartyLinkSnippet? = nil) {
            self.status = status
            self.linkingToken = linkingToken
            self.kind = kind
            self.etag = etag
            self.snippet = snippet
        }
    }
}
