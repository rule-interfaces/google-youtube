import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorStreamInfo: Hashable, Sendable, JSON.Coded {
        @Named("broadcastStreamDelayMs")
        public var broadcastStreamDelayMs: UInt32?
        @Named("embedHtml")
        public var embedHtml: String?
        @Named("enableMonitorStream")
        public var enableMonitorStream: Bool?

        public init(broadcastStreamDelayMs: UInt32? = nil, embedHtml: String? = nil, enableMonitorStream: Bool? = nil) {
            self.broadcastStreamDelayMs = broadcastStreamDelayMs
            self.embedHtml = embedHtml
            self.enableMonitorStream = enableMonitorStream
        }
    }
}
