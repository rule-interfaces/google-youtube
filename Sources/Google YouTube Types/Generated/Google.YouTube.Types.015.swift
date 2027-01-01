public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoLocalization: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var title: String?

        public init(description: String? = nil, title: String? = nil) {
            self.description = description
            self.title = title
        }
    }
}

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoMonetizationDetails: Hashable, Sendable, JSON.Coded {
        public var access: Google.YouTube.AccessPolicy?

        public init(access: Google.YouTube.AccessPolicy? = nil) {
            self.access = access
        }
    }
}
