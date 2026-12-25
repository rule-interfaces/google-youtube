import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Google.YouTube.API.LiveBroadcasts {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cuepoint: Cuepoint.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: Google.YouTube.API.LiveBroadcasts.Cuepoint.Request.CreateQuery,
                _ request: Google.YouTube.API.LiveBroadcasts.Cuepoint.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.Cuepoint
        }
    }
}

extension Google.YouTube.API.LiveBroadcasts.Cuepoint: HTTP.Interface {}

extension Google.YouTube.API.LiveBroadcasts.Cuepoint.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/liveBroadcasts/cuepoint"
        HTTP.Query.form(Google.YouTube.API.LiveBroadcasts.Cuepoint.Request.CreateQuery.self)
        HTTP.Body.json(Google.YouTube.API.LiveBroadcasts.Cuepoint.Request.Create.self)
    }
}

extension Google.YouTube.API.LiveBroadcasts.Cuepoint {
    public enum Request {}
}

extension Google.YouTube.API.LiveBroadcasts.Cuepoint.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var part: [String]?
        public var id: String?

        public init(onBehalfOfContentOwnerChannel: String? = nil, onBehalfOfContentOwner: String? = nil, part: [String]? = nil, id: String? = nil) {
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.part = part
            self.id = id
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        @Named("cueType")
        public var cueType: Google.YouTube.API.LiveBroadcasts.Cuepoint.Request.Create.CueType?
        @Named("durationSecs")
        public var durationSecs: Int64?
        @Named("insertionOffsetTimeMs")
        public var insertionOffsetTimeMs: String?
        public var id: String?
        @Named("walltimeMs")
        public var walltimeMs: String?

        public init(
            etag: String? = nil,
            cueType: Google.YouTube.API.LiveBroadcasts.Cuepoint.Request.Create.CueType? = nil,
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

extension Google.YouTube.API.LiveBroadcasts.Cuepoint.Request.Create {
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
