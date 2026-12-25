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
    public struct Bind: Bind.Interface, Sendable {
        public protocol Interface {
            func create(_ query: Google.YouTube.API.LiveBroadcasts.Bind.Request.CreateQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcast
        }
    }
}

extension Google.YouTube.API.LiveBroadcasts.Bind: HTTP.Interface {}

extension Google.YouTube.API.LiveBroadcasts.Bind.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/liveBroadcasts/bind"
        HTTP.Query.form(Google.YouTube.API.LiveBroadcasts.Bind.Request.CreateQuery.self)
    }
}

extension Google.YouTube.API.LiveBroadcasts.Bind {
    public enum Request {}
}

extension Google.YouTube.API.LiveBroadcasts.Bind.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var id: String
        public var part: [String]
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("streamId")
        public var streamId: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?

        public init(id: String, part: [String], onBehalfOfContentOwner: String? = nil, streamId: String? = nil, onBehalfOfContentOwnerChannel: String? = nil) {
            self.id = id
            self.part = part
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.streamId = streamId
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
        }
    }
}
