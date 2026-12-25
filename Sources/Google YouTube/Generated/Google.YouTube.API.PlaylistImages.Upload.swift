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

extension Google.YouTube.API.PlaylistImages {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func create(_ query: Google.YouTube.API.PlaylistImages.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage
            func replace(_ query: Google.YouTube.API.PlaylistImages.Upload.Request.ReplaceQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage
        }
    }
}

extension Google.YouTube.API.PlaylistImages.Upload: HTTP.Interface {}

extension Google.YouTube.API.PlaylistImages.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/youtube/v3/playlistImages"
        HTTP.Query.form(Google.YouTube.API.PlaylistImages.Upload.Request.CreateQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension Google.YouTube.API.PlaylistImages.Upload.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "upload/youtube/v3/playlistImages"
        HTTP.Query.form(Google.YouTube.API.PlaylistImages.Upload.Request.ReplaceQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension Google.YouTube.API.PlaylistImages.Upload {
    public enum Request {}
}

extension Google.YouTube.API.PlaylistImages.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("uploadType")
        public var uploadType: String
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        public var part: [String]?

        public init(uploadType: String, onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil, part: [String]? = nil) {
            self.uploadType = uploadType
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.part = part
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("uploadType")
        public var uploadType: String
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var part: [String]?

        public init(uploadType: String, onBehalfOfContentOwner: String? = nil, part: [String]? = nil) {
            self.uploadType = uploadType
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.part = part
        }
    }
}
