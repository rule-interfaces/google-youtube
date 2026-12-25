import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveStreamSnippet: Hashable, Sendable, JSON.Coded {
        @Named("channelId")
        public var channelId: String?
        public var description: String?
        @Named("isDefaultStream")
        public var isDefaultStream: Bool?
        @Named("publishedAt")
        public var publishedAt: String?
        public var title: String?

        public init(channelId: String? = nil, description: String? = nil, isDefaultStream: Bool? = nil, publishedAt: String? = nil, title: String? = nil) {
            self.channelId = channelId
            self.description = description
            self.isDefaultStream = isDefaultStream
            self.publishedAt = publishedAt
            self.title = title
        }
    }
}
