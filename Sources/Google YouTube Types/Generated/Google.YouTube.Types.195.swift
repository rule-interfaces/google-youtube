import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailabilityConfigRegionsConfigRegionInterval: Hashable, Sendable, JSON.Coded {
        public var interval: Google.YouTube.Interval?
        @Named("regionCode")
        public var regionCode: String?

        public init(interval: Google.YouTube.Interval? = nil, regionCode: String? = nil) {
            self.interval = interval
            self.regionCode = regionCode
        }
    }
}
