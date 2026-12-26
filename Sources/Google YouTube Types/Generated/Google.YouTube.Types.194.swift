public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Interval: Hashable, Sendable, JSON.Coded {
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.endTime = endTime
            self.startTime = startTime
        }
    }
}
