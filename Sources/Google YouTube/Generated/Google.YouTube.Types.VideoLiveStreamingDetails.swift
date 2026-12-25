import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoLiveStreamingDetails: Hashable, Sendable, JSON.Coded {
        @Named("concurrentViewers")
        public var concurrentViewers: String?
        @Named("actualStartTime")
        public var actualStartTime: String?
        @Named("scheduledEndTime")
        public var scheduledEndTime: String?
        @Named("activeLiveChatId")
        public var activeLiveChatId: String?
        @Named("scheduledStartTime")
        public var scheduledStartTime: String?
        @Named("actualEndTime")
        public var actualEndTime: String?

        public init(
            concurrentViewers: String? = nil,
            actualStartTime: String? = nil,
            scheduledEndTime: String? = nil,
            activeLiveChatId: String? = nil,
            scheduledStartTime: String? = nil,
            actualEndTime: String? = nil
        ) {
            self.concurrentViewers = concurrentViewers
            self.actualStartTime = actualStartTime
            self.scheduledEndTime = scheduledEndTime
            self.activeLiveChatId = activeLiveChatId
            self.scheduledStartTime = scheduledStartTime
            self.actualEndTime = actualEndTime
        }
    }
}
