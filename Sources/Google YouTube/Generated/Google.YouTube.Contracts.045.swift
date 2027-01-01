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
import JSON

extension GoogleYouTubeContracts.API.LiveBroadcasts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transition: Transition.Interface, Sendable {
        public protocol Interface {
            func create(_ query: GoogleYouTubeContracts.API.LiveBroadcasts.Transition.Request.CreateQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcast
        }
    }
}

extension GoogleYouTubeContracts.API.LiveBroadcasts.Transition: HTTP.Interface {}

extension GoogleYouTubeContracts.API.LiveBroadcasts.Transition.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/liveBroadcasts/transition"
        HTTP.Query.form(GoogleYouTubeContracts.API.LiveBroadcasts.Transition.Request.CreateQuery.self)
    }
}

extension GoogleYouTubeContracts.API.LiveBroadcasts.Transition {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.LiveBroadcasts.Transition.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("broadcastStatus")
        public var broadcastStatus: GoogleYouTubeContracts.API.LiveBroadcasts.Transition.Request.CreateQuery.BroadcastStatus
        public var id: String
        public var part: [String]
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        public var fields: String?

        public init(
            broadcastStatus: GoogleYouTubeContracts.API.LiveBroadcasts.Transition.Request.CreateQuery.BroadcastStatus,
            id: String,
            part: [String],
            onBehalfOfContentOwner: String? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            fields: String? = nil
        ) {
            self.broadcastStatus = broadcastStatus
            self.id = id
            self.part = part
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.LiveBroadcasts.Transition.Request.CreateQuery.BroadcastStatus {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.LiveBroadcasts.Transition.Request.CreateQuery {
    public enum BroadcastStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case statusUnspecified
        case testing
        case live
        case complete
    }
}
