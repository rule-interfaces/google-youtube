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

extension GoogleYouTubeContracts.API.Thumbnails {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Set: GoogleYouTubeContracts.API.Thumbnails.Set.Interface, Sendable {
        public protocol Interface {
            var upload: GoogleYouTubeContracts.API.Thumbnails.Set.Upload { get }
            var resumable: GoogleYouTubeContracts.API.Thumbnails.Set.Resumable { get }
            func create(_ query: GoogleYouTubeContracts.API.Thumbnails.Set.Request.CreateQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.ThumbnailSetResponse
        }
    }
}

extension GoogleYouTubeContracts.API.Thumbnails.Set: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Thumbnails.Set.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/thumbnails/set"
        HTTP.Query.form(GoogleYouTubeContracts.API.Thumbnails.Set.Request.CreateQuery.self)
    }
}

extension GoogleYouTubeContracts.API.Thumbnails.Set {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Thumbnails.Set.Request {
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
