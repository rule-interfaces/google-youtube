import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelTopicDetails: Hashable, Sendable, JSON.Coded {
        @Named("topicCategories")
        public var topicCategories: [String]?
        @Named("topicIds")
        public var topicIds: [String]?

        public init(topicCategories: [String]? = nil, topicIds: [String]? = nil) {
            self.topicCategories = topicCategories
            self.topicIds = topicIds
        }
    }
}
