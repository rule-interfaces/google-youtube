public import Byte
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
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
import JSON

extension GoogleYouTubeContracts.API.Resumable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Videos: Videos.Interface, Sendable {
        public protocol Interface {
            func send(
                url: IETF.RFC.`3986`.URI,
                _ headers: GoogleYouTubeContracts.API.Resumable.Videos.Request.SendHeaders,
                _ request: [Byte]
            ) async throws(Google.YouTube.Failure) -> HTTP.Reply.Message<GoogleYouTubeContracts.API.Resumable.Videos.Reply.SendHeaders, GoogleYouTubeContracts.API.Resumable.Videos.Reply.SendReply>
        }
    }
}

extension GoogleYouTubeContracts.API.Resumable.Videos: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Resumable.Videos.Send: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Target.Address()
        HTTP.Header.record(GoogleYouTubeContracts.API.Resumable.Videos.Request.SendHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var isAddressed: Bool { true }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GoogleYouTubeContracts.API.Resumable.Videos.Reply.SendHeaders>,
                HTTP.Reply.Cases<GoogleYouTubeContracts.API.Resumable.Videos.Reply.SendReply>
            >,
            Google.YouTube.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GoogleYouTubeContracts.API.Resumable.Videos.Reply.SendHeaders.self), GoogleYouTubeContracts.API.Resumable.Videos.Reply.SendReply.coder, redirects: true),
            or: Google.YouTube.Failure.refusal
        )
    }
}

extension GoogleYouTubeContracts.API.Resumable.Videos {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Resumable.Videos.Request {
    public struct SendHeaders: Hashable, HTTP.Header.Record {
        public var contentRange: String?

        public init(contentRange: String? = nil) {
            self.contentRange = contentRange
        }
    }
}

extension GoogleYouTubeContracts.API.Resumable.Videos {
    public enum Reply {}
}

extension GoogleYouTubeContracts.API.Resumable.Videos.Reply {
    public struct SendHeaders: Hashable, HTTP.Header.Record {
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}

extension GoogleYouTubeContracts.API.Resumable.Videos.Reply {
    public enum SendReply: Hashable, Sendable {
        case ok(Google.YouTube.Video)
        case created(Google.YouTube.Video)
        case status308
    }
}

extension GoogleYouTubeContracts.API.Resumable.Videos.Request.SendHeaders {
    public static var names: [String] { ["Content-Range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentRange: values.contentRange)
    }

    public var values: Values { .init(contentRange: contentRange) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleYouTubeContracts.API.Resumable.Videos.Request.SendHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Range")
        public var contentRange: String?

        public init(contentRange: String? = nil) {
            self.contentRange = contentRange
        }
    }
}

extension GoogleYouTubeContracts.API.Resumable.Videos.Reply.SendHeaders {
    public static var names: [String] { ["Range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(range: values.range)
    }

    public var values: Values { .init(range: range) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleYouTubeContracts.API.Resumable.Videos.Reply.SendHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Range")
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}

extension GoogleYouTubeContracts.API.Resumable.Videos.Reply.SendReply {
    static var coder: HTTP.Reply.Cases<GoogleYouTubeContracts.API.Resumable.Videos.Reply.SendReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Google.YouTube.Video.coder).parse(&reply))
                case 201: .created(try HTTP.Reply.JSON(Google.YouTube.Video.coder).parse(&reply))
                case 308: .status308
                default: throw .malformed
                }
            },
            writing: { (value: GoogleYouTubeContracts.API.Resumable.Videos.Reply.SendReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Google.YouTube.Video.coder).serialize(value, into: &reply)
                case (.created(let value), 201): try HTTP.Reply.JSON(Google.YouTube.Video.coder).serialize(value, into: &reply)
                case (.status308, 308): break
                default: throw .unprintable
                }
            }
        )
    }
}
