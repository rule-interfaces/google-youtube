import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoStatsSnippet: Hashable, Sendable, JSON.Coded {
        @Named("publishTime")
        public var publishTime: String?

        public init(publishTime: String? = nil) {
            self.publishTime = publishTime
        }
    }
}
