import Coder_Macros
public import IETF_RFC_3986
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(nulls: .omitted)
    public struct Thumbnail: JSON.Coded, Sendable, Hashable {
        public var url: IETF.RFC.`3986`.URI
        public var width: Int?
        public var height: Int?

        public init(url: IETF.RFC.`3986`.URI, width: Int? = nil, height: Int? = nil) {
            self.url = url
            self.width = width
            self.height = height
        }
    }
}
