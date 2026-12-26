import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LevelDetails: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?

        public init(displayName: String? = nil) {
            self.displayName = displayName
        }
    }
}
