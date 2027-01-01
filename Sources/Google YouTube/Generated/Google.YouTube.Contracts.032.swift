public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface

extension GoogleYouTubeContracts.API.Resumable.Watermarks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Set: GoogleYouTubeContracts.API.Resumable.Watermarks.Set.Interface, Sendable {
        public protocol Interface {
            func send(
                url: IETF.RFC.`3986`.URI,
                _ headers: GoogleYouTubeContracts.API.Resumable.Watermarks.Set.Request.SendHeaders,
                _ request: [Byte]
            ) async throws(Google.YouTube.Failure) -> HTTP.Reply.Message<GoogleYouTubeContracts.API.Resumable.Watermarks.Set.Reply.SendHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension GoogleYouTubeContracts.API.Resumable.Watermarks.Set: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Resumable.Watermarks.Set.Send: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Target.Address()
        HTTP.Header.record(GoogleYouTubeContracts.API.Resumable.Watermarks.Set.Request.SendHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var isAddressed: Bool { true }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GoogleYouTubeContracts.API.Resumable.Watermarks.Set.Reply.SendHeaders>, HTTP.Reply.Nothing>,
            Google.YouTube.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GoogleYouTubeContracts.API.Resumable.Watermarks.Set.Reply.SendHeaders.self), HTTP.Reply.Nothing(), redirects: true),
            or: Google.YouTube.Failure.refusal
        )
    }
}

extension GoogleYouTubeContracts.API.Resumable.Watermarks.Set {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Resumable.Watermarks.Set.Request {
    public struct SendHeaders: Hashable, HTTP.Header.Record {
        public var contentRange: String?

        public init(contentRange: String? = nil) {
            self.contentRange = contentRange
        }
    }
}

extension GoogleYouTubeContracts.API.Resumable.Watermarks.Set {
    public enum Reply {}
}

extension GoogleYouTubeContracts.API.Resumable.Watermarks.Set.Reply {
    public struct SendHeaders: Hashable, HTTP.Header.Record {
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}

extension GoogleYouTubeContracts.API.Resumable.Watermarks.Set.Request.SendHeaders {
    public static var names: [String] { ["Content-Range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentRange: values.contentRange)
    }

    public var values: Values { .init(contentRange: contentRange) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleYouTubeContracts.API.Resumable.Watermarks.Set.Request.SendHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Range")
        public var contentRange: String?

        public init(contentRange: String? = nil) {
            self.contentRange = contentRange
        }
    }
}

extension GoogleYouTubeContracts.API.Resumable.Watermarks.Set.Reply.SendHeaders {
    public static var names: [String] { ["Range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(range: values.range)
    }

    public var values: Values { .init(range: range) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleYouTubeContracts.API.Resumable.Watermarks.Set.Reply.SendHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Range")
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}
