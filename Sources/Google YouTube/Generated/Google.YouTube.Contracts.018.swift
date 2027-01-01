import Coder_Macros
public import Form
import Form_IETF_RFC_4648
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_4648
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension GoogleYouTubeContracts.API.Watermarks.Set {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resumable: Resumable.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Request.CreateQuery,
                _ headers: GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Request.CreateHeaders,
                _ request: GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Request.Create
            ) async throws(Google.YouTube.Failure) -> HTTP.Reply.Message<GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension GoogleYouTubeContracts.API.Watermarks.Set.Resumable: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "resumable/upload/youtube/v3/watermarks/set"
        HTTP.Query.Pair("uploadType", "resumable")
        HTTP.Query.form(GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Request.CreateQuery.self)
        HTTP.Header.record(GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Request.CreateHeaders.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Reply.CreateHeaders>, HTTP.Reply.Nothing>,
            Google.YouTube.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Reply.CreateHeaders.self), HTTP.Reply.Nothing()), or: Google.YouTube.Failure.refusal)
    }
}

extension GoogleYouTubeContracts.API.Watermarks.Set.Resumable {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Request {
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

extension GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xUploadContentType: String?
        public var xUploadContentLength: Int64?

        public init(xUploadContentType: String? = nil, xUploadContentLength: Int64? = nil) {
            self.xUploadContentType = xUploadContentType
            self.xUploadContentLength = xUploadContentLength
        }
    }
}

extension GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var timing: Google.YouTube.InvideoTiming
        @Named("imageBytes")
        public var imageBytes: IETF.RFC.`4648`.Base64.Bytes?
        @Named("imageUrl")
        public var imageUrl: String?
        public var position: Google.YouTube.InvideoPosition?
        @Named("targetChannelId")
        public var targetChannelId: String?

        public init(
            timing: Google.YouTube.InvideoTiming,
            imageBytes: IETF.RFC.`4648`.Base64.Bytes? = nil,
            imageUrl: String? = nil,
            position: Google.YouTube.InvideoPosition? = nil,
            targetChannelId: String? = nil
        ) {
            self.timing = timing
            self.imageBytes = imageBytes
            self.imageUrl = imageUrl
            self.position = position
            self.targetChannelId = targetChannelId
        }
    }
}

extension GoogleYouTubeContracts.API.Watermarks.Set.Resumable {
    public enum Reply {}
}

extension GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var location: String

        public init(location: String) {
            self.location = location
        }
    }
}

extension GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Request.CreateHeaders {
    public static var names: [String] { ["X-Upload-Content-Type", "X-Upload-Content-Length"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xUploadContentType: values.xUploadContentType, xUploadContentLength: values.xUploadContentLength)
    }

    public var values: Values { .init(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Request.CreateHeaders {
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

extension GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleYouTubeContracts.API.Watermarks.Set.Resumable.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String

        public init(location: String) {
            self.location = location
        }
    }
}
