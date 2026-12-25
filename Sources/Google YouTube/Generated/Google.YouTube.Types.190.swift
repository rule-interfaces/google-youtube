import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityContentDetailsSubscription: Hashable, Sendable, JSON.Coded {
        @Named("resourceId")
        public var resourceId: Google.YouTube.ResourceId?

        public init(resourceId: Google.YouTube.ResourceId? = nil) {
            self.resourceId = resourceId
        }
    }
}
