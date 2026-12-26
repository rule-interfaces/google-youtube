import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoPaidProductPlacementDetails: Hashable, Sendable, JSON.Coded {
        @Named("hasPaidProductPlacement")
        public var hasPaidProductPlacement: Bool?

        public init(hasPaidProductPlacement: Bool? = nil) {
            self.hasPaidProductPlacement = hasPaidProductPlacement
        }
    }
}
