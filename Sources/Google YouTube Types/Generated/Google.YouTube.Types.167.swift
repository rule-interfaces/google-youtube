import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalizedProperty: Hashable, Sendable, JSON.Coded {
        public var `default`: String?
        @Named("defaultLanguage")
        public var defaultLanguage: Google.YouTube.LanguageTag?
        public var localized: [Google.YouTube.LocalizedString]?

        public init(default: String? = nil, defaultLanguage: Google.YouTube.LanguageTag? = nil, localized: [Google.YouTube.LocalizedString]? = nil) {
            self.`default` = `default`
            self.defaultLanguage = defaultLanguage
            self.localized = localized
        }
    }
}
