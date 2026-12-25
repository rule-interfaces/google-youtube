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

extension Google.YouTube.API.Captions {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func create(_ query: Google.YouTube.API.Captions.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption
            func replace(_ query: Google.YouTube.API.Captions.Upload.Request.ReplaceQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.Caption
        }
    }
}

extension Google.YouTube.API.Captions.Upload: HTTP.Interface {}

extension Google.YouTube.API.Captions.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/youtube/v3/captions"
        HTTP.Query.form(Google.YouTube.API.Captions.Upload.Request.CreateQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension Google.YouTube.API.Captions.Upload.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "upload/youtube/v3/captions"
        HTTP.Query.form(Google.YouTube.API.Captions.Upload.Request.ReplaceQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension Google.YouTube.API.Captions.Upload {
    public enum Request {}
}

extension Google.YouTube.API.Captions.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("uploadType")
        public var uploadType: String
        public var sync: Bool?
        @Named("onBehalfOf")
        public var onBehalfOf: String?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?

        public init(part: [String], uploadType: String, sync: Bool? = nil, onBehalfOf: String? = nil, onBehalfOfContentOwner: String? = nil) {
            self.part = part
            self.uploadType = uploadType
            self.sync = sync
            self.onBehalfOf = onBehalfOf
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("uploadType")
        public var uploadType: String
        @Named("onBehalfOf")
        public var onBehalfOf: String?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var sync: Bool?

        public init(part: [String], uploadType: String, onBehalfOf: String? = nil, onBehalfOfContentOwner: String? = nil, sync: Bool? = nil) {
            self.part = part
            self.uploadType = uploadType
            self.onBehalfOf = onBehalfOf
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.sync = sync
        }
    }
}
