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

extension Google.YouTube.API.Thumbnails {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Set: Set.Interface, Sendable {
        public protocol Interface {
            var upload: Google.YouTube.API.Thumbnails.Set.Upload { get }
            func create(_ query: Google.YouTube.API.Thumbnails.Set.Request.CreateQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.ThumbnailSetResponse
        }
    }
}

extension Google.YouTube.API.Thumbnails.Set: HTTP.Interface {}

extension Google.YouTube.API.Thumbnails.Set.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/thumbnails/set"
        HTTP.Query.form(Google.YouTube.API.Thumbnails.Set.Request.CreateQuery.self)
    }
}

extension Google.YouTube.API.Thumbnails.Set {
    public enum Request {}
}

extension Google.YouTube.API.Thumbnails.Set.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("videoId")
        public var videoId: String
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?

        public init(videoId: String, onBehalfOfContentOwner: String? = nil) {
            self.videoId = videoId
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
        }
    }
}
