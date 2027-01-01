public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoProcessingDetailsProcessingProgress: Hashable, Sendable, JSON.Coded {
        @Named("partsProcessed")
        public var partsProcessed: Coder::Coder.Text<UInt64>?
        @Named("partsTotal")
        public var partsTotal: Coder::Coder.Text<UInt64>?
        @Named("timeLeftMs")
        public var timeLeftMs: Coder::Coder.Text<UInt64>?

        public init(partsProcessed: Coder::Coder.Text<UInt64>? = nil, partsTotal: Coder::Coder.Text<UInt64>? = nil, timeLeftMs: Coder::Coder.Text<UInt64>? = nil) {
            self.partsProcessed = partsProcessed
            self.partsTotal = partsTotal
            self.timeLeftMs = timeLeftMs
        }
    }
}
