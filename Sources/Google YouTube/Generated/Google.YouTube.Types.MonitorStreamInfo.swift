import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorStreamInfo: Hashable, Sendable, JSON.Coded {
        @Named("broadcastStreamDelayMs")
        public var broadcastStreamDelayMs: Int64?
        @Named("enableMonitorStream")
        public var enableMonitorStream: Bool?
        @Named("embedHtml")
        public var embedHtml: String?

        public init(broadcastStreamDelayMs: Int64? = nil, enableMonitorStream: Bool? = nil, embedHtml: String? = nil) {
            self.broadcastStreamDelayMs = broadcastStreamDelayMs
            self.enableMonitorStream = enableMonitorStream
            self.embedHtml = embedHtml
        }
    }
}
