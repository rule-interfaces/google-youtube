import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoCategorySnippet: Hashable, Sendable, JSON.Coded {
        public var assignable: Bool?
        @Named("channelId")
        public var channelId: String?
        public var title: String?

        public init(assignable: Bool? = nil, channelId: String? = nil, title: String? = nil) {
            self.assignable = assignable
            self.channelId = channelId
            self.title = title
        }
    }
}
