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
    public struct Bind: Bind.Interface, Sendable {
        public protocol Interface {
            func create(_ query: GoogleYouTubeContracts.API.LiveBroadcasts.Bind.Request.CreateQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveBroadcast
        }
    }
}

extension GoogleYouTubeContracts.API.LiveBroadcasts.Bind: HTTP.Interface {}

extension GoogleYouTubeContracts.API.LiveBroadcasts.Bind.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/liveBroadcasts/bind"
        HTTP.Query.form(GoogleYouTubeContracts.API.LiveBroadcasts.Bind.Request.CreateQuery.self)
    }
}

extension GoogleYouTubeContracts.API.LiveBroadcasts.Bind {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.LiveBroadcasts.Bind.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var id: String
        public var part: [String]
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        @Named("streamId")
        public var streamId: String?
        public var fields: String?

        public init(id: String, part: [String], onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil, streamId: String? = nil, fields: String? = nil) {
            self.id = id
            self.part = part
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.streamId = streamId
            self.fields = fields
        }
    }
}
