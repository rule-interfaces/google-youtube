import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cuepoint: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        @Named("cueType")
        public var cueType: Google.YouTube.Cuepoint.CueType?
        @Named("durationSecs")
        public var durationSecs: Int64?
        @Named("insertionOffsetTimeMs")
        public var insertionOffsetTimeMs: String?
        public var id: String?
        @Named("walltimeMs")
        public var walltimeMs: String?

        public init(
            etag: String? = nil,
            cueType: Google.YouTube.Cuepoint.CueType? = nil,
            durationSecs: Int64? = nil,
            insertionOffsetTimeMs: String? = nil,
            id: String? = nil,
            walltimeMs: String? = nil
        ) {
            self.etag = etag
            self.cueType = cueType
            self.durationSecs = durationSecs
            self.insertionOffsetTimeMs = insertionOffsetTimeMs
            self.id = id
            self.walltimeMs = walltimeMs
        }
    }
}

extension Google.YouTube.Cuepoint {
    public enum CueType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case cueTypeUnspecified
        case cueTypeAd
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "cueTypeUnspecified": .cueTypeUnspecified
                case "cueTypeAd": .cueTypeAd
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .cueTypeUnspecified: "cueTypeUnspecified"
            case .cueTypeAd: "cueTypeAd"
            case .other(let value): value
            }
        }
    }
}
