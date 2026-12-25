public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalizedString: Hashable, Sendable, JSON.Coded {
        public var language: String?
        public var value: String?

        public init(language: String? = nil, value: String? = nil) {
            self.language = language
            self.value = value
        }
    }
}
