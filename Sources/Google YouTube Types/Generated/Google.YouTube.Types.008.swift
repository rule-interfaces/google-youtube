public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelBannerResource: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var kind: String?
        public var url: String?

        public init(etag: String? = nil, kind: String? = nil, url: String? = nil) {
            self.etag = etag
            self.kind = kind
            self.url = url
        }
    }
}
