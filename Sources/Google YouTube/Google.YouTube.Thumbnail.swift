public import Cardinal
import Coder_Macros
public import IETF_RFC_3986
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(nulls: .omitted)
    public struct Thumbnail: JSON.Coded, Sendable, Hashable {
        public var url: IETF.RFC.`3986`.URI
        public var width: Cardinal?
        public var height: Cardinal?

        public init(url: IETF.RFC.`3986`.URI, width: Cardinal? = nil, height: Cardinal? = nil) {
            self.url = url
            self.width = width
            self.height = height
        }
    }
}
