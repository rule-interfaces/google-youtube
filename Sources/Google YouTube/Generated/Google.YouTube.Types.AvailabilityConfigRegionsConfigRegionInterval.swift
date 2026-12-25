import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailabilityConfigRegionsConfigRegionInterval: Hashable, Sendable, JSON.Coded {
        @Named("regionCode")
        public var regionCode: String?
        public var interval: Google.YouTube.Interval?

        public init(regionCode: String? = nil, interval: Google.YouTube.Interval? = nil) {
            self.regionCode = regionCode
            self.interval = interval
        }
    }
}
