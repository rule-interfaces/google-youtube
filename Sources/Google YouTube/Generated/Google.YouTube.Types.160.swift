import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoSuggestionsTagSuggestion: Hashable, Sendable, JSON.Coded {
        @Named("categoryRestricts")
        public var categoryRestricts: [String]?
        public var tag: String?

        public init(categoryRestricts: [String]? = nil, tag: String? = nil) {
            self.categoryRestricts = categoryRestricts
            self.tag = tag
        }
    }
}
