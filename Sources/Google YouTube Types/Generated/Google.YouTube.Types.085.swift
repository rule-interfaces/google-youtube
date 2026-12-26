import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartyLink: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var kind: String?
        @Named("linkingToken")
        public var linkingToken: String?
        public var snippet: Google.YouTube.ThirdPartyLinkSnippet?
        public var status: Google.YouTube.ThirdPartyLinkStatus?

        public init(etag: String? = nil, kind: String? = nil, linkingToken: String? = nil, snippet: Google.YouTube.ThirdPartyLinkSnippet? = nil, status: Google.YouTube.ThirdPartyLinkStatus? = nil) {
            self.etag = etag
            self.kind = kind
            self.linkingToken = linkingToken
            self.snippet = snippet
            self.status = status
        }
    }
}
