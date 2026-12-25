public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Google.YouTube.API.Thumbnails.Set {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func create(_ query: Google.YouTube.API.Thumbnails.Set.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.ThumbnailSetResponse
        }
    }
}

extension Google.YouTube.API.Thumbnails.Set.Upload: HTTP.Interface {}

extension Google.YouTube.API.Thumbnails.Set.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/youtube/v3/thumbnails/set"
        HTTP.Query.form(Google.YouTube.API.Thumbnails.Set.Upload.Request.CreateQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension Google.YouTube.API.Thumbnails.Set.Upload {
    public enum Request {}
}

extension Google.YouTube.API.Thumbnails.Set.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("videoId")
        public var videoId: String
        @Named("uploadType")
        public var uploadType: String
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?

        public init(videoId: String, uploadType: String, onBehalfOfContentOwner: String? = nil) {
            self.videoId = videoId
            self.uploadType = uploadType
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
        }
    }
}
