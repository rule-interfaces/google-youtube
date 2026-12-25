public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Google.YouTube.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VideoTrainability: VideoTrainability.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.VideoTrainability.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoTrainability
        }
    }
}

extension Google.YouTube.API.VideoTrainability: HTTP.Interface {}

extension Google.YouTube.API.VideoTrainability.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/videoTrainability"
        HTTP.Query.form(Google.YouTube.API.VideoTrainability.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.VideoTrainability {
    public enum Request {}
}

extension Google.YouTube.API.VideoTrainability.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
