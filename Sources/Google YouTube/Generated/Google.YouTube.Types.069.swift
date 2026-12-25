public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistLocalization: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var title: String?

        public init(description: String? = nil, title: String? = nil) {
            self.description = description
            self.title = title
        }
    }
}
