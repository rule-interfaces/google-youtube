public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct I18nLanguageSnippet: Hashable, Sendable, JSON.Coded {
        public var hl: String?
        public var name: String?

        public init(hl: String? = nil, name: String? = nil) {
            self.hl = hl
            self.name = name
        }
    }
}
