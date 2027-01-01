import Coder_Macros
public import Form
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface

extension GoogleYouTubeContracts.API.Thumbnails.Set {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resumable: Resumable.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Request.CreateQuery,
                _ headers: GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Request.CreateHeaders
            ) async throws(Google.YouTube.Failure) -> HTTP.Reply.Message<GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension GoogleYouTubeContracts.API.Thumbnails.Set.Resumable: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "resumable/upload/youtube/v3/thumbnails/set"
        HTTP.Query.Pair("uploadType", "resumable")
        HTTP.Query.form(GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Request.CreateQuery.self)
        HTTP.Header.record(GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Request.CreateHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Reply.CreateHeaders>, HTTP.Reply.Nothing>,
            Google.YouTube.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Reply.CreateHeaders.self), HTTP.Reply.Nothing()), or: Google.YouTube.Failure.refusal)
    }
}

extension GoogleYouTubeContracts.API.Thumbnails.Set.Resumable {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Request {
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

extension GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xUploadContentType: String?
        public var xUploadContentLength: Int64?

        public init(xUploadContentType: String? = nil, xUploadContentLength: Int64? = nil) {
            self.xUploadContentType = xUploadContentType
            self.xUploadContentLength = xUploadContentLength
        }
    }
}

extension GoogleYouTubeContracts.API.Thumbnails.Set.Resumable {
    public enum Reply {}
}

extension GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var location: String

        public init(location: String) {
            self.location = location
        }
    }
}

extension GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Request.CreateHeaders {
    public static var names: [String] { ["X-Upload-Content-Type", "X-Upload-Content-Length"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xUploadContentType: values.xUploadContentType, xUploadContentLength: values.xUploadContentLength)
    }

    public var values: Values { .init(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Upload-Content-Type")
        public var xUploadContentType: String?
        @Named("X-Upload-Content-Length")
        public var xUploadContentLength: Int64?

        public init(xUploadContentType: String? = nil, xUploadContentLength: Int64? = nil) {
            self.xUploadContentType = xUploadContentType
            self.xUploadContentLength = xUploadContentLength
        }
    }
}

extension GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleYouTubeContracts.API.Thumbnails.Set.Resumable.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String

        public init(location: String) {
            self.location = location
        }
    }
}
