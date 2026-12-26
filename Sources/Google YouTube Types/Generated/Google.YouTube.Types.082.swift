public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartyLinkListResponse: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var items: [Google.YouTube.ThirdPartyLink]?
        public var kind: String?

        public init(etag: String? = nil, items: [Google.YouTube.ThirdPartyLink]? = nil, kind: String? = nil) {
            self.etag = etag
            self.items = items
            self.kind = kind
        }
    }
}
