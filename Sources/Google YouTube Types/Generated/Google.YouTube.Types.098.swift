public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoLiveStreamingDetails: Hashable, Sendable, JSON.Coded {
        @Named("activeLiveChatId")
        public var activeLiveChatId: String?
        @Named("actualEndTime")
        public var actualEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("actualStartTime")
        public var actualStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("concurrentViewers")
        public var concurrentViewers: Coder::Coder.Text<UInt64>?
        @Named("scheduledEndTime")
        public var scheduledEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("scheduledStartTime")
        public var scheduledStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            activeLiveChatId: String? = nil,
            actualEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            actualStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            concurrentViewers: Coder::Coder.Text<UInt64>? = nil,
            scheduledEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scheduledStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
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
