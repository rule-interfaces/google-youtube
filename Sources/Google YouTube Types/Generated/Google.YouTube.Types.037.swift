public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveBroadcastContentDetails: Hashable, Sendable, JSON.Coded {
        @Named("availabilityConfig")
        public var availabilityConfig: Google.YouTube.AvailabilityConfig?
        @Named("boundStreamId")
        public var boundStreamId: String?
        @Named("boundStreamLastUpdateTimeMs")
        public var boundStreamLastUpdateTimeMs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("closedCaptionsType")
        public var closedCaptionsType: Google.YouTube.LiveBroadcastContentDetails.ClosedCaptionsType?
        @Named("enableAutoStart")
        public var enableAutoStart: Bool?
        @Named("enableAutoStop")
        public var enableAutoStop: Bool?
        @Named("enableClosedCaptions")
        public var enableClosedCaptions: Bool?
        @Named("enableContentEncryption")
        public var enableContentEncryption: Bool?
        @Named("enableDvr")
        public var enableDvr: Bool?
        @Named("enableEmbed")
        public var enableEmbed: Bool?
        @Named("enableLowLatency")
        public var enableLowLatency: Bool?
        @Named("latencyPreference")
        public var latencyPreference: Google.YouTube.LiveBroadcastContentDetails.LatencyPreference?
        public var mesh: IETF.RFC.`4648`.Base64.Bytes?
        @Named("monitorStream")
        public var monitorStream: Google.YouTube.MonitorStreamInfo?
        public var projection: Google.YouTube.LiveBroadcastContentDetails.Projection?
        @Named("recordFromStart")
        public var recordFromStart: Bool?
        @Named("startWithSlate")
        public var startWithSlate: Bool?
        @Named("stereoLayout")
        public var stereoLayout: Google.YouTube.LiveBroadcastContentDetails.StereoLayout?

        public init(
            availabilityConfig: Google.YouTube.AvailabilityConfig? = nil,
            boundStreamId: String? = nil,
            boundStreamLastUpdateTimeMs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            closedCaptionsType: Google.YouTube.LiveBroadcastContentDetails.ClosedCaptionsType? = nil,
            enableAutoStart: Bool? = nil,
            enableAutoStop: Bool? = nil,
            enableClosedCaptions: Bool? = nil,
            enableContentEncryption: Bool? = nil,
            enableDvr: Bool? = nil,
            enableEmbed: Bool? = nil,
            enableLowLatency: Bool? = nil,
            latencyPreference: Google.YouTube.LiveBroadcastContentDetails.LatencyPreference? = nil,
            mesh: IETF.RFC.`4648`.Base64.Bytes? = nil,
            monitorStream: Google.YouTube.MonitorStreamInfo? = nil,
            projection: Google.YouTube.LiveBroadcastContentDetails.Projection? = nil,
            recordFromStart: Bool? = nil,
            startWithSlate: Bool? = nil,
            stereoLayout: Google.YouTube.LiveBroadcastContentDetails.StereoLayout? = nil
        ) {
            self.availabilityConfig = availabilityConfig
            self.boundStreamId = boundStreamId
            self.boundStreamLastUpdateTimeMs = boundStreamLastUpdateTimeMs
            self.closedCaptionsType = closedCaptionsType
            self.enableAutoStart = enableAutoStart
            self.enableAutoStop = enableAutoStop
            self.enableClosedCaptions = enableClosedCaptions
            self.enableContentEncryption = enableContentEncryption
            self.enableDvr = enableDvr
            self.enableEmbed = enableEmbed
            self.enableLowLatency = enableLowLatency
            self.latencyPreference = latencyPreference
            self.mesh = mesh
            self.monitorStream = monitorStream
            self.projection = projection
            self.recordFromStart = recordFromStart
            self.startWithSlate = startWithSlate
            self.stereoLayout = stereoLayout
        }
    }
}

extension Google.YouTube.LiveBroadcastContentDetails.ClosedCaptionsType {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closedCaptionsTypeUnspecified: "closedCaptionsTypeUnspecified"
        case .closedCaptionsDisabled: "closedCaptionsDisabled"
        case .closedCaptionsHttpPost: "closedCaptionsHttpPost"
        case .closedCaptionsEmbedded: "closedCaptionsEmbedded"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.LiveBroadcastContentDetails.LatencyPreference {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .latencyPreferenceUnspecified: "latencyPreferenceUnspecified"
        case .normal: "normal"
        case .low: "low"
        case .ultraLow: "ultraLow"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.LiveBroadcastContentDetails.Projection {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .projectionUnspecified: "projectionUnspecified"
        case .rectangular: "rectangular"
        case ._360: "360"
        case .mesh: "mesh"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.LiveBroadcastContentDetails.StereoLayout {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stereoLayoutUnspecified: "stereoLayoutUnspecified"
        case .mono: "mono"
        case .leftRight: "leftRight"
        case .topBottom: "topBottom"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.LiveBroadcastContentDetails {
    public enum ClosedCaptionsType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closedCaptionsTypeUnspecified
        case closedCaptionsDisabled
        case closedCaptionsHttpPost
        case closedCaptionsEmbedded
        case other(String)
    }
}

extension Google.YouTube.LiveBroadcastContentDetails {
    public enum LatencyPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case latencyPreferenceUnspecified
        case normal
        case low
        case ultraLow
        case other(String)
    }
}

extension Google.YouTube.LiveBroadcastContentDetails {
    public enum Projection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case projectionUnspecified
        case rectangular
        case _360
        case mesh
        case other(String)
    }
}

extension Google.YouTube.LiveBroadcastContentDetails {
    public enum StereoLayout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stereoLayoutUnspecified
        case mono
        case leftRight
        case topBottom
        case other(String)
    }
}
