public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessPolicy: Hashable, Sendable, JSON.Coded {
        public var allowed: Bool?
        public var exception: [String]?

        public init(allowed: Bool? = nil, exception: [String]? = nil) {
            self.allowed = allowed
            self.exception = exception
        }
    }
}
