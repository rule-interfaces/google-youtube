public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Thumbnail: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var height: Int64?
        public var width: Int64?

        public init(url: String? = nil, height: Int64? = nil, width: Int64? = nil) {
            self.url = url
            self.height = height
            self.width = width
        }
    }
}
