import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Interval: Hashable, Sendable, JSON.Coded {
        @Named("endTime")
        public var endTime: String?
        @Named("startTime")
        public var startTime: String?

        public init(endTime: String? = nil, startTime: String? = nil) {
            self.endTime = endTime
            self.startTime = startTime
        }
    }
}
