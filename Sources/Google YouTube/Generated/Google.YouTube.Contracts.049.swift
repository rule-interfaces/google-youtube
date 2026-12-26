public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension GoogleYouTubeContracts.API.Watermarks.Set {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func create(_ query: GoogleYouTubeContracts.API.Watermarks.Set.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure)
        }
    }
}

extension GoogleYouTubeContracts.API.Watermarks.Set.Upload: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Watermarks.Set.Upload.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/youtube/v3/watermarks/set"
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Query.form(GoogleYouTubeContracts.API.Watermarks.Set.Upload.Request.CreateQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension GoogleYouTubeContracts.API.Watermarks.Set.Upload {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Watermarks.Set.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("channelId")
        public var channelId: String
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?

        public init(channelId: String, onBehalfOfContentOwner: String? = nil) {
            self.channelId = channelId
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
        }
    }
}
