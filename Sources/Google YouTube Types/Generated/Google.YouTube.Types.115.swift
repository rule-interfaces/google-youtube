public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PropertyValue: Hashable, Sendable, JSON.Coded {
        public var property: String?
        public var value: String?

        public init(property: String? = nil, value: String? = nil) {
            self.property = property
            self.value = value
        }
    }
}
