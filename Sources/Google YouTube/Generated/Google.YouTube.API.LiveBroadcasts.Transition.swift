import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Google.YouTube.API.LiveBroadcasts {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transition: Transition.Interface, Sendable {
        public protocol Interface {
            func create(_ query: Google.YouTube.API.LiveBroadcasts.Transition.Request.CreateQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcast
        }
    }
}

extension Google.YouTube.API.LiveBroadcasts.Transition: HTTP.Interface {}

extension Google.YouTube.API.LiveBroadcasts.Transition.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/liveBroadcasts/transition"
        HTTP.Query.form(Google.YouTube.API.LiveBroadcasts.Transition.Request.CreateQuery.self)
    }
}

extension Google.YouTube.API.LiveBroadcasts.Transition {
    public enum Request {}
}

extension Google.YouTube.API.LiveBroadcasts.Transition.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var id: String
        public var part: [String]
        @Named("broadcastStatus")
        public var broadcastStatus: Google.YouTube.API.LiveBroadcasts.Transition.Request.CreateQuery.BroadcastStatus
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?

        public init(
            id: String,
            part: [String],
            broadcastStatus: Google.YouTube.API.LiveBroadcasts.Transition.Request.CreateQuery.BroadcastStatus,
            onBehalfOfContentOwner: String? = nil,
            onBehalfOfContentOwnerChannel: String? = nil
        ) {
            self.id = id
            self.part = part
            self.broadcastStatus = broadcastStatus
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
        }
    }
}

extension Google.YouTube.API.LiveBroadcasts.Transition.Request.CreateQuery {
    public enum BroadcastStatus: String, Hashable, Sendable, Form.Coded {
        case statusUnspecified
        case testing
        case live
        case complete
    }
}
