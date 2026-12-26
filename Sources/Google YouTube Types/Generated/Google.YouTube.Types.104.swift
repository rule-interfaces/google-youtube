public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoRecordingDetails: Hashable, Sendable, JSON.Coded {
        public var location: Google.YouTube.GeoPoint?
        @Named("locationDescription")
        public var locationDescription: String?
        @Named("recordingDate")
        public var recordingDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(location: Google.YouTube.GeoPoint? = nil, locationDescription: String? = nil, recordingDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.location = location
            self.locationDescription = locationDescription
            self.recordingDate = recordingDate
        }
    }
}
