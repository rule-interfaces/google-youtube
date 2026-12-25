public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoContentDetailsRegionRestriction: Hashable, Sendable, JSON.Coded {
        public var allowed: [String]?
        public var blocked: [String]?

        public init(allowed: [String]? = nil, blocked: [String]? = nil) {
            self.allowed = allowed
            self.blocked = blocked
        }
    }
}
