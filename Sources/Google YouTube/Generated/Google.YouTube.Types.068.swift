import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistContentDetails: Hashable, Sendable, JSON.Coded {
        @Named("itemCount")
        public var itemCount: Int64?

        public init(itemCount: Int64? = nil) {
            self.itemCount = itemCount
        }
    }
}
