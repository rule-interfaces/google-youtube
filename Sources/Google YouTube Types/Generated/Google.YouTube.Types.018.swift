public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelContentOwnerDetails: Hashable, Sendable, JSON.Coded {
        @Named("contentOwner")
        public var contentOwner: String?
        @Named("timeLinked")
        public var timeLinked: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(contentOwner: String? = nil, timeLinked: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.contentOwner = contentOwner
            self.timeLinked = timeLinked
        }
    }
}
