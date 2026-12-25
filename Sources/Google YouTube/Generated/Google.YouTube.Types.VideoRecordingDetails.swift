import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoRecordingDetails: Hashable, Sendable, JSON.Coded {
        @Named("locationDescription")
        public var locationDescription: String?
        public var location: Google.YouTube.GeoPoint?
        @Named("recordingDate")
        public var recordingDate: String?

        public init(locationDescription: String? = nil, location: Google.YouTube.GeoPoint? = nil, recordingDate: String? = nil) {
            self.locationDescription = locationDescription
            self.location = location
            self.recordingDate = recordingDate
        }
    }
}
