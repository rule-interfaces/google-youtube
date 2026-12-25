public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelSectionLocalization: Hashable, Sendable, JSON.Coded {
        public var title: String?

        public init(title: String? = nil) {
            self.title = title
        }
    }
}
