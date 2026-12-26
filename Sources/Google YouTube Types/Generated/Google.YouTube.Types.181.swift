public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoStatsSnippet: Hashable, Sendable, JSON.Coded {
        @Named("publishTime")
        public var publishTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(publishTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.publishTime = publishTime
        }
    }
}
