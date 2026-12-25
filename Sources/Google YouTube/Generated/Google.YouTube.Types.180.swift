public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoStatsContentDetails: Hashable, Sendable, JSON.Coded {
        public var duration: String?

        public init(duration: String? = nil) {
            self.duration = duration
        }
    }
}
