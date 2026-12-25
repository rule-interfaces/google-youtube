import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelContentOwnerDetails: Hashable, Sendable, JSON.Coded {
        @Named("timeLinked")
        public var timeLinked: String?
        @Named("contentOwner")
        public var contentOwner: String?

        public init(timeLinked: String? = nil, contentOwner: String? = nil) {
            self.timeLinked = timeLinked
            self.contentOwner = contentOwner
        }
    }
}
