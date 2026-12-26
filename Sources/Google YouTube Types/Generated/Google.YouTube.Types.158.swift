import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoProcessingDetailsProcessingProgress: Hashable, Sendable, JSON.Coded {
        @Named("partsProcessed")
        public var partsProcessed: String?
        @Named("partsTotal")
        public var partsTotal: String?
        @Named("timeLeftMs")
        public var timeLeftMs: String?

        public init(partsProcessed: String? = nil, partsTotal: String? = nil, timeLeftMs: String? = nil) {
            self.partsProcessed = partsProcessed
            self.partsTotal = partsTotal
            self.timeLeftMs = timeLeftMs
        }
    }
}
