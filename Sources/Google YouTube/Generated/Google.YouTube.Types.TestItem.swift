import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestItem: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        @Named("featuredPart")
        public var featuredPart: Bool?
        public var snippet: JSON?
        public var gaia: String?
        public var id: String?

        public init(etag: String? = nil, featuredPart: Bool? = nil, snippet: JSON? = nil, gaia: String? = nil, id: String? = nil) {
            self.etag = etag
            self.featuredPart = featuredPart
            self.snippet = snippet
            self.gaia = gaia
            self.id = id
        }
    }
}
