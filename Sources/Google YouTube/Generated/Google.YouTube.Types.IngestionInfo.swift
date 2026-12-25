import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestionInfo: Hashable, Sendable, JSON.Coded {
        @Named("streamName")
        public var streamName: String?
        @Named("rtmpsIngestionAddress")
        public var rtmpsIngestionAddress: String?
        @Named("backupIngestionAddress")
        public var backupIngestionAddress: String?
        @Named("ingestionAddress")
        public var ingestionAddress: String?
        @Named("rtmpsBackupIngestionAddress")
        public var rtmpsBackupIngestionAddress: String?

        public init(streamName: String? = nil, rtmpsIngestionAddress: String? = nil, backupIngestionAddress: String? = nil, ingestionAddress: String? = nil, rtmpsBackupIngestionAddress: String? = nil)
        {
            self.streamName = streamName
            self.rtmpsIngestionAddress = rtmpsIngestionAddress
            self.backupIngestionAddress = backupIngestionAddress
            self.ingestionAddress = ingestionAddress
            self.rtmpsBackupIngestionAddress = rtmpsBackupIngestionAddress
        }
    }
}
