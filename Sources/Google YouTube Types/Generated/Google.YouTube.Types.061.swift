public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cuepoint: Hashable, Sendable, JSON.Coded {
        @Named("cueType")
        public var cueType: Google.YouTube.Cuepoint.CueType?
        @Named("durationSecs")
        public var durationSecs: UInt32?
        public var etag: String?
        public var id: String?
        @Named("insertionOffsetTimeMs")
        public var insertionOffsetTimeMs: Coder::Coder.Text<Int64>?
        @Named("walltimeMs")
        public var walltimeMs: Coder::Coder.Text<UInt64>?

        public init(
            cueType: Google.YouTube.Cuepoint.CueType? = nil,
            durationSecs: UInt32? = nil,
            etag: String? = nil,
            id: String? = nil,
            insertionOffsetTimeMs: Coder::Coder.Text<Int64>? = nil,
            walltimeMs: Coder::Coder.Text<UInt64>? = nil
        ) {
            self.cueType = cueType
            self.durationSecs = durationSecs
            self.etag = etag
            self.id = id
            self.insertionOffsetTimeMs = insertionOffsetTimeMs
            self.walltimeMs = walltimeMs
        }
    }
}

extension Google.YouTube.Cuepoint.CueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cueTypeUnspecified": .cueTypeUnspecified
            case "cueTypeAd": .cueTypeAd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cueTypeUnspecified: "cueTypeUnspecified"
        case .cueTypeAd: "cueTypeAd"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.Cuepoint {
    public enum CueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cueTypeUnspecified
        case cueTypeAd
        case other(String)
    }
}
