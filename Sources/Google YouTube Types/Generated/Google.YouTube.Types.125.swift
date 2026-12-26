import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CuepointSchedule: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        @Named("pauseAdsUntil")
        public var pauseAdsUntil: String?
        @Named("repeatIntervalSecs")
        public var repeatIntervalSecs: Int32?
        @Named("scheduleStrategy")
        public var scheduleStrategy: Google.YouTube.CuepointSchedule.ScheduleStrategy?

        public init(enabled: Bool? = nil, pauseAdsUntil: String? = nil, repeatIntervalSecs: Int32? = nil, scheduleStrategy: Google.YouTube.CuepointSchedule.ScheduleStrategy? = nil) {
            self.enabled = enabled
            self.pauseAdsUntil = pauseAdsUntil
            self.repeatIntervalSecs = repeatIntervalSecs
            self.scheduleStrategy = scheduleStrategy
        }
    }
}

extension Google.YouTube.CuepointSchedule.ScheduleStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scheduleStrategyUnspecified": .scheduleStrategyUnspecified
            case "concurrent": .concurrent
            case "nonConcurrent": .nonConcurrent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduleStrategyUnspecified: "scheduleStrategyUnspecified"
        case .concurrent: "concurrent"
        case .nonConcurrent: "nonConcurrent"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.CuepointSchedule {
    public enum ScheduleStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduleStrategyUnspecified
        case concurrent
        case nonConcurrent
        case other(String)
    }
}
