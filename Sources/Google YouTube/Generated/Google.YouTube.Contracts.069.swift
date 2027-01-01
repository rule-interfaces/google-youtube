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

extension GoogleYouTubeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VideoTrainability: VideoTrainability.Interface, Sendable {
        public protocol Interface {
            func get(_ query: GoogleYouTubeContracts.API.VideoTrainability.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoTrainability
        }
    }
}

extension GoogleYouTubeContracts.API.VideoTrainability: HTTP.Interface {}

extension GoogleYouTubeContracts.API.VideoTrainability.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/videoTrainability"
        HTTP.Query.form(GoogleYouTubeContracts.API.VideoTrainability.Request.GetQuery.self)
    }
}

extension GoogleYouTubeContracts.API.VideoTrainability {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.VideoTrainability.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var fields: String?

        public init(id: String? = nil, fields: String? = nil) {
            self.id = id
            self.fields = fields
        }
    }
}
