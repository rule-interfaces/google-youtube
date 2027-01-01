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

extension GoogleYouTubeContracts.API.LiveChat.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transition: Transition.Interface, Sendable {
        public protocol Interface {
            func create(_ query: GoogleYouTubeContracts.API.LiveChat.Messages.Transition.Request.CreateQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatMessage
        }
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Messages.Transition: HTTP.Interface {}

extension GoogleYouTubeContracts.API.LiveChat.Messages.Transition.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/liveChat/messages/transition"
        HTTP.Query.form(GoogleYouTubeContracts.API.LiveChat.Messages.Transition.Request.CreateQuery.self)
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Messages.Transition {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.LiveChat.Messages.Transition.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var status: GoogleYouTubeContracts.API.LiveChat.Messages.Transition.Request.CreateQuery.Status?
        public var fields: String?

        public init(id: String? = nil, status: GoogleYouTubeContracts.API.LiveChat.Messages.Transition.Request.CreateQuery.Status? = nil, fields: String? = nil) {
            self.id = id
            self.status = status
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Messages.Transition.Request.CreateQuery.Status {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.LiveChat.Messages.Transition.Request.CreateQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case statusUnspecified
        case closed
    }
}
