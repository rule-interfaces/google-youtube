import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Interval: Hashable, Sendable, JSON.Coded {
        @Named("startTime")
        public var startTime: String?
        @Named("endTime")
        public var endTime: String?

        public init(startTime: String? = nil, endTime: String? = nil) {
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}
