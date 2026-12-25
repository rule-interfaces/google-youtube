import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelContentOwnerDetails: Hashable, Sendable, JSON.Coded {
        @Named("contentOwner")
        public var contentOwner: String?
        @Named("timeLinked")
        public var timeLinked: String?

        public init(contentOwner: String? = nil, timeLinked: String? = nil) {
            self.contentOwner = contentOwner
            self.timeLinked = timeLinked
        }
    }
}
