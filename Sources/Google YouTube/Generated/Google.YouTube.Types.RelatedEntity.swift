public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedEntity: Hashable, Sendable, JSON.Coded {
        public var entity: Google.YouTube.Entity?

        public init(entity: Google.YouTube.Entity? = nil) {
            self.entity = entity
        }
    }
}
