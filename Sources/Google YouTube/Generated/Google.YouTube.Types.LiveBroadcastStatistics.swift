import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveBroadcastStatistics: Hashable, Sendable, JSON.Coded {
        @Named("concurrentViewers")
        public var concurrentViewers: String?

        public init(concurrentViewers: String? = nil) {
            self.concurrentViewers = concurrentViewers
        }
    }
}
