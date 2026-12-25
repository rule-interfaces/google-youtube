public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoMonetizationDetails: Hashable, Sendable, JSON.Coded {
        public var access: Google.YouTube.AccessPolicy?

        public init(access: Google.YouTube.AccessPolicy? = nil) {
            self.access = access
        }
    }
}
