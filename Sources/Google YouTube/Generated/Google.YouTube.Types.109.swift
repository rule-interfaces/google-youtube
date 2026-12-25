import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoTopicDetails: Hashable, Sendable, JSON.Coded {
        @Named("relevantTopicIds")
        public var relevantTopicIds: [String]?
        @Named("topicCategories")
        public var topicCategories: [String]?
        @Named("topicIds")
        public var topicIds: [String]?

        public init(relevantTopicIds: [String]? = nil, topicCategories: [String]? = nil, topicIds: [String]? = nil) {
            self.relevantTopicIds = relevantTopicIds
            self.topicCategories = topicCategories
            self.topicIds = topicIds
        }
    }
}
