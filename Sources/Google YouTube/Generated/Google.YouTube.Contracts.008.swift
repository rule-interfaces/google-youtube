public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleYouTubeContracts.API.PlaylistImages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func multipart(
                _ query: GoogleYouTubeContracts.API.PlaylistImages.Upload.Request.MultipartQuery,
                _ request: HTTP.Body.Multipart.Related<Google.YouTube.PlaylistImage>
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage
            func multipartUpload(
                _ query: GoogleYouTubeContracts.API.PlaylistImages.Upload.Request.MultipartUploadQuery,
                _ request: HTTP.Body.Multipart.Related<Google.YouTube.PlaylistImage>
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage
            func create(_ query: GoogleYouTubeContracts.API.PlaylistImages.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage
            func replace(_ query: GoogleYouTubeContracts.API.PlaylistImages.Upload.Request.ReplaceQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.PlaylistImage
        }
    }
}

extension GoogleYouTubeContracts.API.PlaylistImages.Upload: HTTP.Interface {}

extension GoogleYouTubeContracts.API.PlaylistImages.Upload.Multipart: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/youtube/v3/playlistImages"
        HTTP.Query.Pair("uploadType", "multipart")
        HTTP.Query.form(GoogleYouTubeContracts.API.PlaylistImages.Upload.Request.MultipartQuery.self)
        HTTP.Body.related(HTTP.Body.JSON(Google.YouTube.PlaylistImage.coder))
    }
}

extension GoogleYouTubeContracts.API.PlaylistImages.Upload.MultipartUpload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "upload/youtube/v3/playlistImages"
        HTTP.Query.Pair("uploadType", "multipart")
        HTTP.Query.form(GoogleYouTubeContracts.API.PlaylistImages.Upload.Request.MultipartUploadQuery.self)
        HTTP.Body.related(HTTP.Body.JSON(Google.YouTube.PlaylistImage.coder))
    }
}

extension GoogleYouTubeContracts.API.PlaylistImages.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/youtube/v3/playlistImages"
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Query.form(GoogleYouTubeContracts.API.PlaylistImages.Upload.Request.CreateQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension GoogleYouTubeContracts.API.PlaylistImages.Upload.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "upload/youtube/v3/playlistImages"
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Query.form(GoogleYouTubeContracts.API.PlaylistImages.Upload.Request.ReplaceQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension GoogleYouTubeContracts.API.PlaylistImages.Upload {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.PlaylistImages.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MultipartQuery: Hashable, Sendable, Form.Coded {
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        public var part: [String]?
        public var fields: String?

        public init(onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil, part: [String]? = nil, fields: String? = nil) {
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.part = part
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.PlaylistImages.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MultipartUploadQuery: Hashable, Sendable, Form.Coded {
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var part: [String]?
        public var fields: String?

        public init(onBehalfOfContentOwner: String? = nil, part: [String]? = nil, fields: String? = nil) {
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.part = part
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.PlaylistImages.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        public var part: [String]?
        public var fields: String?

        public init(onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil, part: [String]? = nil, fields: String? = nil) {
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.part = part
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.PlaylistImages.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var part: [String]?
        public var fields: String?

        public init(onBehalfOfContentOwner: String? = nil, part: [String]? = nil, fields: String? = nil) {
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.part = part
            self.fields = fields
        }
    }
}
