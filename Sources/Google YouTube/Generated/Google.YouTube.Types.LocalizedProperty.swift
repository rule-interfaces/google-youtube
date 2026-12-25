import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalizedProperty: Hashable, Sendable, JSON.Coded {
        @Named("defaultLanguage")
        public var defaultLanguage: Google.YouTube.LanguageTag?
        public var localized: [Google.YouTube.LocalizedString]?
        public var `default`: String?

        public init(defaultLanguage: Google.YouTube.LanguageTag? = nil, localized: [Google.YouTube.LocalizedString]? = nil, `default`: String? = nil) {
            self.defaultLanguage = defaultLanguage
            self.localized = localized
            self.`default` = `default`
        }
    }
}
