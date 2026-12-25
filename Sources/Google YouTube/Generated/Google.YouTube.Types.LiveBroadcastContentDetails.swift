import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveBroadcastContentDetails: Hashable, Sendable, JSON.Coded {
        @Named("enableContentEncryption")
        public var enableContentEncryption: Bool?
        @Named("enableEmbed")
        public var enableEmbed: Bool?
        public var mesh: String?
        @Named("recordFromStart")
        public var recordFromStart: Bool?
        @Named("availabilityConfig")
        public var availabilityConfig: Google.YouTube.AvailabilityConfig?
        @Named("latencyPreference")
        public var latencyPreference: Google.YouTube.LiveBroadcastContentDetails.LatencyPreference?
        @Named("enableAutoStart")
        public var enableAutoStart: Bool?
        @Named("stereoLayout")
        public var stereoLayout: Google.YouTube.LiveBroadcastContentDetails.StereoLayout?
        @Named("enableDvr")
        public var enableDvr: Bool?
        @Named("enableLowLatency")
        public var enableLowLatency: Bool?
        public var projection: Google.YouTube.LiveBroadcastContentDetails.Projection?
        @Named("boundStreamLastUpdateTimeMs")
        public var boundStreamLastUpdateTimeMs: String?
        @Named("startWithSlate")
        public var startWithSlate: Bool?
        @Named("enableAutoStop")
        public var enableAutoStop: Bool?
        @Named("monitorStream")
        public var monitorStream: Google.YouTube.MonitorStreamInfo?
        @Named("enableClosedCaptions")
        public var enableClosedCaptions: Bool?
        @Named("boundStreamId")
        public var boundStreamId: String?
        @Named("closedCaptionsType")
        public var closedCaptionsType: Google.YouTube.LiveBroadcastContentDetails.ClosedCaptionsType?

        public init(
            enableContentEncryption: Bool? = nil,
            enableEmbed: Bool? = nil,
            mesh: String? = nil,
            recordFromStart: Bool? = nil,
            availabilityConfig: Google.YouTube.AvailabilityConfig? = nil,
            latencyPreference: Google.YouTube.LiveBroadcastContentDetails.LatencyPreference? = nil,
            enableAutoStart: Bool? = nil,
            stereoLayout: Google.YouTube.LiveBroadcastContentDetails.StereoLayout? = nil,
            enableDvr: Bool? = nil,
            enableLowLatency: Bool? = nil,
            projection: Google.YouTube.LiveBroadcastContentDetails.Projection? = nil,
            boundStreamLastUpdateTimeMs: String? = nil,
            startWithSlate: Bool? = nil,
            enableAutoStop: Bool? = nil,
            monitorStream: Google.YouTube.MonitorStreamInfo? = nil,
            enableClosedCaptions: Bool? = nil,
            boundStreamId: String? = nil,
            closedCaptionsType: Google.YouTube.LiveBroadcastContentDetails.ClosedCaptionsType? = nil
        ) {
            self.enableContentEncryption = enableContentEncryption
            self.enableEmbed = enableEmbed
            self.mesh = mesh
            self.recordFromStart = recordFromStart
            self.availabilityConfig = availabilityConfig
            self.latencyPreference = latencyPreference
            self.enableAutoStart = enableAutoStart
            self.stereoLayout = stereoLayout
            self.enableDvr = enableDvr
            self.enableLowLatency = enableLowLatency
            self.projection = projection
            self.boundStreamLastUpdateTimeMs = boundStreamLastUpdateTimeMs
            self.startWithSlate = startWithSlate
            self.enableAutoStop = enableAutoStop
            self.monitorStream = monitorStream
            self.enableClosedCaptions = enableClosedCaptions
            self.boundStreamId = boundStreamId
            self.closedCaptionsType = closedCaptionsType
        }
    }
}

extension Google.YouTube.LiveBroadcastContentDetails {
    public enum LatencyPreference: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case latencyPreferenceUnspecified
        case normal
        case low
        case ultraLow
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "latencyPreferenceUnspecified": .latencyPreferenceUnspecified
                case "normal": .normal
                case "low": .low
                case "ultraLow": .ultraLow
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .latencyPreferenceUnspecified: "latencyPreferenceUnspecified"
            case .normal: "normal"
            case .low: "low"
            case .ultraLow: "ultraLow"
            case .other(let value): value
            }
        }
    }
}

extension Google.YouTube.LiveBroadcastContentDetails {
    public enum StereoLayout: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case stereoLayoutUnspecified
        case mono
        case leftRight
        case topBottom
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "stereoLayoutUnspecified": .stereoLayoutUnspecified
                case "mono": .mono
                case "leftRight": .leftRight
                case "topBottom": .topBottom
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .stereoLayoutUnspecified: "stereoLayoutUnspecified"
            case .mono: "mono"
            case .leftRight: "leftRight"
            case .topBottom: "topBottom"
            case .other(let value): value
            }
        }
    }
}

extension Google.YouTube.LiveBroadcastContentDetails {
    public enum Projection: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case projectionUnspecified
        case rectangular
        case _360
        case mesh
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "projectionUnspecified": .projectionUnspecified
                case "rectangular": .rectangular
                case "360": ._360
                case "mesh": .mesh
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .projectionUnspecified: "projectionUnspecified"
            case .rectangular: "rectangular"
            case ._360: "360"
            case .mesh: "mesh"
            case .other(let value): value
            }
        }
    }
}

extension Google.YouTube.LiveBroadcastContentDetails {
    public enum ClosedCaptionsType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case closedCaptionsTypeUnspecified
        case closedCaptionsDisabled
        case closedCaptionsHttpPost
        case closedCaptionsEmbedded
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "closedCaptionsTypeUnspecified": .closedCaptionsTypeUnspecified
                case "closedCaptionsDisabled": .closedCaptionsDisabled
                case "closedCaptionsHttpPost": .closedCaptionsHttpPost
                case "closedCaptionsEmbedded": .closedCaptionsEmbedded
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .closedCaptionsTypeUnspecified: "closedCaptionsTypeUnspecified"
            case .closedCaptionsDisabled: "closedCaptionsDisabled"
            case .closedCaptionsHttpPost: "closedCaptionsHttpPost"
            case .closedCaptionsEmbedded: "closedCaptionsEmbedded"
            case .other(let value): value
            }
        }
    }
}
