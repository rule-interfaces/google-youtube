public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartyLinkListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Google.YouTube.ThirdPartyLink]?
        public var kind: String?
        public var etag: String?

        public init(items: [Google.YouTube.ThirdPartyLink]? = nil, kind: String? = nil, etag: String? = nil) {
            self.items = items
            self.kind = kind
            self.etag = etag
        }
    }
}
