public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleYouTubeContracts.API.Watermarks.Set {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func multipart(
                _ query: GoogleYouTubeContracts.API.Watermarks.Set.Upload.Request.MultipartQuery,
                _ request: HTTP.Body.Multipart.Related<Google.YouTube.InvideoBranding>
            ) async throws(Google.YouTube.Failure)
            func create(_ query: GoogleYouTubeContracts.API.Watermarks.Set.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure)
        }
    }
}

extension GoogleYouTubeContracts.API.Watermarks.Set.Upload: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Watermarks.Set.Upload.Multipart: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/youtube/v3/watermarks/set"
        HTTP.Query.Pair("uploadType", "multipart")
        HTTP.Query.form(GoogleYouTubeContracts.API.Watermarks.Set.Upload.Request.MultipartQuery.self)
        HTTP.Body.related(HTTP.Body.JSON(Google.YouTube.InvideoBranding.coder))
    }
}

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
    public struct MultipartQuery: Hashable, Sendable, Form.Coded {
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
