public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Thumbnail: Hashable, Sendable, JSON.Coded {
        public var height: Int64?
        public var url: String?
        public var width: Int64?

        public init(height: Int64? = nil, url: String? = nil, width: Int64? = nil) {
            self.height = height
            self.url = url
            self.width = width
        }
    }
}
