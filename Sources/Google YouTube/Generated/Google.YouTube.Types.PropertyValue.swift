public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PropertyValue: Hashable, Sendable, JSON.Coded {
        public var value: String?
        public var property: String?

        public init(value: String? = nil, property: String? = nil) {
            self.value = value
            self.property = property
        }
    }
}
