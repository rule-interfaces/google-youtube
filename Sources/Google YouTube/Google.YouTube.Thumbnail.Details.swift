import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Google.YouTube.Thumbnail {
    @Memberwise
    @Coded(nulls: .omitted)
    public struct Details: JSON.Coded, Sendable, Hashable {
        @Named("default")
        public var small: Google.YouTube.Thumbnail? = nil
        public var medium: Google.YouTube.Thumbnail?
        public var high: Google.YouTube.Thumbnail?
        public var standard: Google.YouTube.Thumbnail?
        public var maxres: Google.YouTube.Thumbnail?
    }
}
