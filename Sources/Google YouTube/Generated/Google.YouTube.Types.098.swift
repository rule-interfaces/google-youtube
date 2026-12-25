import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoLiveStreamingDetails: Hashable, Sendable, JSON.Coded {
        @Named("activeLiveChatId")
        public var activeLiveChatId: String?
        @Named("actualEndTime")
        public var actualEndTime: String?
        @Named("actualStartTime")
        public var actualStartTime: String?
        @Named("concurrentViewers")
        public var concurrentViewers: String?
        @Named("scheduledEndTime")
        public var scheduledEndTime: String?
        @Named("scheduledStartTime")
        public var scheduledStartTime: String?

        public init(
            activeLiveChatId: String? = nil,
            actualEndTime: String? = nil,
            actualStartTime: String? = nil,
            concurrentViewers: String? = nil,
            scheduledEndTime: String? = nil,
            scheduledStartTime: String? = nil
        ) {
            self.activeLiveChatId = activeLiveChatId
            self.actualEndTime = actualEndTime
            self.actualStartTime = actualStartTime
            self.concurrentViewers = concurrentViewers
            self.scheduledEndTime = scheduledEndTime
            self.scheduledStartTime = scheduledStartTime
        }
    }
}
