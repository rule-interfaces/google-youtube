import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailabilityConfigRegionsConfig: Hashable, Sendable, JSON.Coded {
        @Named("regionIntervals")
        public var regionIntervals: [Google.YouTube.AvailabilityConfigRegionsConfigRegionInterval]?

        public init(regionIntervals: [Google.YouTube.AvailabilityConfigRegionsConfigRegionInterval]? = nil) {
            self.regionIntervals = regionIntervals
        }
    }
}
