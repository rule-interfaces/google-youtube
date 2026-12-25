import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoRecordingDetails: Hashable, Sendable, JSON.Coded {
        public var location: Google.YouTube.GeoPoint?
        @Named("locationDescription")
        public var locationDescription: String?
        @Named("recordingDate")
        public var recordingDate: String?

        public init(location: Google.YouTube.GeoPoint? = nil, locationDescription: String? = nil, recordingDate: String? = nil) {
            self.location = location
            self.locationDescription = locationDescription
            self.recordingDate = recordingDate
        }
    }
}
