import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoCategorySnippet: Hashable, Sendable, JSON.Coded {
        public var assignable: Bool?
        public var title: String?
        @Named("channelId")
        public var channelId: String?

        public init(assignable: Bool? = nil, title: String? = nil, channelId: String? = nil) {
            self.assignable = assignable
            self.title = title
            self.channelId = channelId
        }
    }
}
