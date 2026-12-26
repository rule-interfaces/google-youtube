public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveBroadcastStatistics: Hashable, Sendable, JSON.Coded {
        @Named("concurrentViewers")
        public var concurrentViewers: Coder::Coder.Text<UInt64>?

        public init(concurrentViewers: Coder::Coder.Text<UInt64>? = nil) {
            self.concurrentViewers = concurrentViewers
        }
    }
}
