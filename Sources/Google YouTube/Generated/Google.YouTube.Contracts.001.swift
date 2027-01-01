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

extension GoogleYouTubeContracts.API.Captions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func multipart(
                _ query: GoogleYouTubeContracts.API.Captions.Upload.Request.MultipartQuery,
                _ request: HTTP.Body.Multipart.Related<Google.YouTube.Caption>
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption
            func multipartUpload(
                _ query: GoogleYouTubeContracts.API.Captions.Upload.Request.MultipartUploadQuery,
                _ request: HTTP.Body.Multipart.Related<Google.YouTube.Caption>
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption
            func create(_ query: GoogleYouTubeContracts.API.Captions.Upload.Request.CreateQuery, _ request: HTTP.Body.Media) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption
            func replace(_ query: GoogleYouTubeContracts.API.Captions.Upload.Request.ReplaceQuery, _ request: HTTP.Body.Media) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption
        }
    }
}

extension GoogleYouTubeContracts.API.Captions.Upload: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Captions.Upload.Multipart: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/youtube/v3/captions"
        HTTP.Query.Pair("uploadType", "multipart")
        HTTP.Query.form(GoogleYouTubeContracts.API.Captions.Upload.Request.MultipartQuery.self)
        HTTP.Body.related(HTTP.Body.JSON(Google.YouTube.Caption.coder))
    }
}

extension GoogleYouTubeContracts.API.Captions.Upload.MultipartUpload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "upload/youtube/v3/captions"
        HTTP.Query.Pair("uploadType", "multipart")
        HTTP.Query.form(GoogleYouTubeContracts.API.Captions.Upload.Request.MultipartUploadQuery.self)
        HTTP.Body.related(HTTP.Body.JSON(Google.YouTube.Caption.coder))
    }
}

extension GoogleYouTubeContracts.API.Captions.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/youtube/v3/captions"
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Query.form(GoogleYouTubeContracts.API.Captions.Upload.Request.CreateQuery.self)
        HTTP.Body.Media.Coder()
    }
}

extension GoogleYouTubeContracts.API.Captions.Upload.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "upload/youtube/v3/captions"
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Query.form(GoogleYouTubeContracts.API.Captions.Upload.Request.ReplaceQuery.self)
        HTTP.Body.Media.Coder()
    }
}

extension GoogleYouTubeContracts.API.Captions.Upload {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Captions.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MultipartQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOf")
        public var onBehalfOf: String?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var sync: Bool?
        public var fields: String?

        public init(part: [String], onBehalfOf: String? = nil, onBehalfOfContentOwner: String? = nil, sync: Bool? = nil, fields: String? = nil) {
            self.part = part
            self.onBehalfOf = onBehalfOf
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.sync = sync
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.Captions.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MultipartUploadQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOf")
        public var onBehalfOf: String?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var sync: Bool?
        public var fields: String?

        public init(part: [String], onBehalfOf: String? = nil, onBehalfOfContentOwner: String? = nil, sync: Bool? = nil, fields: String? = nil) {
            self.part = part
            self.onBehalfOf = onBehalfOf
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.sync = sync
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.Captions.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOf")
        public var onBehalfOf: String?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var sync: Bool?
        public var fields: String?

        public init(part: [String], onBehalfOf: String? = nil, onBehalfOfContentOwner: String? = nil, sync: Bool? = nil, fields: String? = nil) {
            self.part = part
            self.onBehalfOf = onBehalfOf
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.sync = sync
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.Captions.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOf")
        public var onBehalfOf: String?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var sync: Bool?
        public var fields: String?

        public init(part: [String], onBehalfOf: String? = nil, onBehalfOfContentOwner: String? = nil, sync: Bool? = nil, fields: String? = nil) {
            self.part = part
            self.onBehalfOf = onBehalfOf
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.sync = sync
            self.fields = fields
        }
    }
}
