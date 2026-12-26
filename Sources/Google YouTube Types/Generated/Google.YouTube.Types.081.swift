public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestItem: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        @Named("featuredPart")
        public var featuredPart: Bool?
        public var gaia: Coder::Coder.Text<Int64>?
        public var id: String?
        public var snippet: JSON?

        public init(etag: String? = nil, featuredPart: Bool? = nil, gaia: Coder::Coder.Text<Int64>? = nil, id: String? = nil, snippet: JSON? = nil) {
            self.etag = etag
            self.featuredPart = featuredPart
            self.gaia = gaia
            self.id = id
            self.snippet = snippet
        }
    }
}
