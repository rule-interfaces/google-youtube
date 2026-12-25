import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailabilityConfig: Hashable, Sendable, JSON.Coded {
        @Named("globalConfig")
        public var globalConfig: Google.YouTube.AvailabilityConfigGlobalConfig?
        @Named("regionsConfig")
        public var regionsConfig: Google.YouTube.AvailabilityConfigRegionsConfig?

        public init(globalConfig: Google.YouTube.AvailabilityConfigGlobalConfig? = nil, regionsConfig: Google.YouTube.AvailabilityConfigRegionsConfig? = nil) {
            self.globalConfig = globalConfig
            self.regionsConfig = regionsConfig
        }
    }
}
