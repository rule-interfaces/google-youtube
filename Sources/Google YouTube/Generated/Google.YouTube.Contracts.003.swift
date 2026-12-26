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

extension GoogleYouTubeContracts.API.Captions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func create(_ query: GoogleYouTubeContracts.API.Captions.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption
            func replace(_ query: GoogleYouTubeContracts.API.Captions.Upload.Request.ReplaceQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption
        }
    }
}

extension GoogleYouTubeContracts.API.Captions.Upload: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Captions.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/youtube/v3/captions"
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Query.form(GoogleYouTubeContracts.API.Captions.Upload.Request.CreateQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension GoogleYouTubeContracts.API.Captions.Upload.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "upload/youtube/v3/captions"
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Query.form(GoogleYouTubeContracts.API.Captions.Upload.Request.ReplaceQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension GoogleYouTubeContracts.API.Captions.Upload {
    public enum Request {}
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

        public init(part: [String], onBehalfOf: String? = nil, onBehalfOfContentOwner: String? = nil, sync: Bool? = nil) {
            self.part = part
            self.onBehalfOf = onBehalfOf
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.sync = sync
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

        public init(part: [String], onBehalfOf: String? = nil, onBehalfOfContentOwner: String? = nil, sync: Bool? = nil) {
            self.part = part
            self.onBehalfOf = onBehalfOf
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.sync = sync
        }
    }
}
