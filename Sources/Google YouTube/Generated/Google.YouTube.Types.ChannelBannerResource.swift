public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelBannerResource: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        public var etag: String?
        public var url: String?

        public init(kind: String? = nil, etag: String? = nil, url: String? = nil) {
            self.kind = kind
            self.etag = etag
            self.url = url
        }
    }
}
