public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleYouTubeContracts.API.Thumbnails.Set {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func create(_ query: GoogleYouTubeContracts.API.Thumbnails.Set.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.ThumbnailSetResponse
        }
    }
}

extension GoogleYouTubeContracts.API.Thumbnails.Set.Upload: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Thumbnails.Set.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/youtube/v3/thumbnails/set"
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Query.form(GoogleYouTubeContracts.API.Thumbnails.Set.Upload.Request.CreateQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension GoogleYouTubeContracts.API.Thumbnails.Set.Upload {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Thumbnails.Set.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("videoId")
        public var videoId: String
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var fields: String?

        public init(videoId: String, onBehalfOfContentOwner: String? = nil, fields: String? = nil) {
            self.videoId = videoId
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.fields = fields
        }
    }
}
