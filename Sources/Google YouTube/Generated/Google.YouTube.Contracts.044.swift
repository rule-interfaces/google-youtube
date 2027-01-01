public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleYouTubeContracts.API.LiveBroadcasts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cuepoint: Cuepoint.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Request.CreateQuery,
                _ request: GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.Cuepoint
        }
    }
}

extension GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint: HTTP.Interface {}

extension GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/liveBroadcasts/cuepoint"
        HTTP.Query.form(GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Request.CreateQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Request.Create.self)
    }
}

extension GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var id: String?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        public var part: [String]?
        public var fields: String?

        public init(id: String? = nil, onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil, part: [String]? = nil, fields: String? = nil) {
            self.id = id
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.part = part
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("cueType")
        public var cueType: GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Request.Create.CueType?
        @Named("durationSecs")
        public var durationSecs: UInt32?
        public var etag: String?
        public var id: String?
        @Named("insertionOffsetTimeMs")
        public var insertionOffsetTimeMs: Coder::Coder.Text<Int64>?
        @Named("walltimeMs")
        public var walltimeMs: Coder::Coder.Text<UInt64>?

        public init(
            cueType: GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Request.Create.CueType? = nil,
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

extension GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Request.Create.CueType {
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

extension GoogleYouTubeContracts.API.LiveBroadcasts.Cuepoint.Request.Create {
    public enum CueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cueTypeUnspecified
        case cueTypeAd
        case other(String)
    }
}
