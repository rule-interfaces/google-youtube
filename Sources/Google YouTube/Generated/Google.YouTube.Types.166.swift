public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct I18nRegionSnippet: Hashable, Sendable, JSON.Coded {
        public var gl: String?
        public var name: String?

        public init(gl: String? = nil, name: String? = nil) {
            self.gl = gl
            self.name = name
        }
    }
}
