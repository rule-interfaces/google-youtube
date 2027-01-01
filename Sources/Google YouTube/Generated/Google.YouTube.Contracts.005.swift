import Coder_Macros
public import Form
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleYouTubeContracts.API.ChannelBanners.Insert {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resumable: Resumable.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Request.CreateQuery,
                _ headers: GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Request.CreateHeaders,
                _ request: GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Request.Create
            ) async throws(Google.YouTube.Failure) -> HTTP.Reply.Message<GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable: HTTP.Interface {}

extension GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "resumable/upload/youtube/v3/channelBanners/insert"
        HTTP.Query.Pair("uploadType", "resumable")
        HTTP.Query.form(GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Request.CreateQuery.self)
        HTTP.Header.record(GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Request.CreateHeaders.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Reply.CreateHeaders>, HTTP.Reply.Nothing>,
            Google.YouTube.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Reply.CreateHeaders.self), HTTP.Reply.Nothing()), or: Google.YouTube.Failure.refusal)
    }
}

extension GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("channelId")
        public var channelId: String?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        public var fields: String?

        public init(channelId: String? = nil, onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil, fields: String? = nil) {
            self.channelId = channelId
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xUploadContentType: String?
        public var xUploadContentLength: Int64?

        public init(xUploadContentType: String? = nil, xUploadContentLength: Int64? = nil) {
            self.xUploadContentType = xUploadContentType
            self.xUploadContentLength = xUploadContentLength
        }
    }
}

extension GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var kind: String?
        public var url: String?

        public init(etag: String? = nil, kind: String? = nil, url: String? = nil) {
            self.etag = etag
            self.kind = kind
            self.url = url
        }
    }
}

extension GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable {
    public enum Reply {}
}

extension GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var location: String

        public init(location: String) {
            self.location = location
        }
    }
}

extension GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Request.CreateHeaders {
    public static var names: [String] { ["X-Upload-Content-Type", "X-Upload-Content-Length"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xUploadContentType: values.xUploadContentType, xUploadContentLength: values.xUploadContentLength)
    }

    public var values: Values { .init(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Request.CreateHeaders {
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

extension GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String

        public init(location: String) {
            self.location = location
        }
    }
}
