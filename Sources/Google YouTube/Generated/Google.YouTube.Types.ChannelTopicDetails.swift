import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelTopicDetails: Hashable, Sendable, JSON.Coded {
        @Named("topicIds")
        public var topicIds: [String]?
        @Named("topicCategories")
        public var topicCategories: [String]?

        public init(topicIds: [String]? = nil, topicCategories: [String]? = nil) {
            self.topicIds = topicIds
            self.topicCategories = topicCategories
        }
    }
}
