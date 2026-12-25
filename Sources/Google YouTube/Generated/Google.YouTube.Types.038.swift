import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveBroadcastMonetizationDetails: Hashable, Sendable, JSON.Coded {
        @Named("cuepointSchedule")
        public var cuepointSchedule: Google.YouTube.CuepointSchedule?

        public init(cuepointSchedule: Google.YouTube.CuepointSchedule? = nil) {
            self.cuepointSchedule = cuepointSchedule
        }
    }
}
