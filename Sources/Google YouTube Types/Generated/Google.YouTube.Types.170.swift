import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailabilityConfigGlobalConfig: Hashable, Sendable, JSON.Coded {
        @Named("excludedRegionCodes")
        public var excludedRegionCodes: [String]?
        public var interval: Google.YouTube.Interval?

        public init(excludedRegionCodes: [String]? = nil, interval: Google.YouTube.Interval? = nil) {
            self.excludedRegionCodes = excludedRegionCodes
            self.interval = interval
        }
    }
}
