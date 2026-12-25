public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeoPoint: Hashable, Sendable, JSON.Coded {
        public var latitude: Double?
        public var altitude: Double?
        public var longitude: Double?

        public init(latitude: Double? = nil, altitude: Double? = nil, longitude: Double? = nil) {
            self.latitude = latitude
            self.altitude = altitude
            self.longitude = longitude
        }
    }
}
