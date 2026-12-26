public import Coder
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoStatsContentDetails: Hashable, Sendable, JSON.Coded {
        public var duration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(duration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil) {
            self.duration = duration
        }
    }
}
