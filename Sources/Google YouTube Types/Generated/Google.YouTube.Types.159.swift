public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeoPoint: Hashable, Sendable, JSON.Coded {
        public var altitude: Double?
        public var latitude: Double?
        public var longitude: Double?

        public init(altitude: Double? = nil, latitude: Double? = nil, longitude: Double? = nil) {
            self.altitude = altitude
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}
