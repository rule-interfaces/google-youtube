import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestionInfo: Hashable, Sendable, JSON.Coded {
        @Named("backupIngestionAddress")
        public var backupIngestionAddress: String?
        @Named("ingestionAddress")
        public var ingestionAddress: String?
        @Named("rtmpsBackupIngestionAddress")
        public var rtmpsBackupIngestionAddress: String?
        @Named("rtmpsIngestionAddress")
        public var rtmpsIngestionAddress: String?
        @Named("streamName")
        public var streamName: String?

        public init(
            backupIngestionAddress: String? = nil,
            ingestionAddress: String? = nil,
            rtmpsBackupIngestionAddress: String? = nil,
            rtmpsIngestionAddress: String? = nil,
            streamName: String? = nil
        ) {
            self.backupIngestionAddress = backupIngestionAddress
            self.ingestionAddress = ingestionAddress
            self.rtmpsBackupIngestionAddress = rtmpsBackupIngestionAddress
            self.rtmpsIngestionAddress = rtmpsIngestionAddress
            self.streamName = streamName
        }
    }
}
