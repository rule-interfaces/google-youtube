import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveStreamSnippet: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("publishedAt")
        public var publishedAt: String?
        public var title: String?
        @Named("channelId")
        public var channelId: String?
        @Named("isDefaultStream")
        public var isDefaultStream: Bool?

        public init(description: String? = nil, publishedAt: String? = nil, title: String? = nil, channelId: String? = nil, isDefaultStream: Bool? = nil) {
            self.description = description
            self.publishedAt = publishedAt
            self.title = title
            self.channelId = channelId
            self.isDefaultStream = isDefaultStream
        }
    }
}
