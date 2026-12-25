public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseType: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedEntity: Hashable, Sendable, JSON.Coded {
        public var entity: Google.YouTube.Entity?

        public init(entity: Google.YouTube.Entity? = nil) {
            self.entity = entity
        }
    }
}
