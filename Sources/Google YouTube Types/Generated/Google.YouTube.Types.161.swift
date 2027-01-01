public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Thumbnail: Hashable, Sendable, JSON.Coded {
        public var height: UInt32?
        public var url: String?
        public var width: UInt32?

        public init(height: UInt32? = nil, url: String? = nil, width: UInt32? = nil) {
            self.height = height
            self.url = url
            self.width = width
        }
    }
}
