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

extension Google.YouTube.API.Videos {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func create(_ query: Google.YouTube.API.Videos.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.Video
        }
    }
}

extension Google.YouTube.API.Videos.Upload: HTTP.Interface {}

extension Google.YouTube.API.Videos.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/youtube/v3/videos"
        HTTP.Query.form(Google.YouTube.API.Videos.Upload.Request.CreateQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension Google.YouTube.API.Videos.Upload {
    public enum Request {}
}

extension Google.YouTube.API.Videos.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("uploadType")
        public var uploadType: String
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        public var stabilize: Bool?
        @Named("autoLevels")
        public var autoLevels: Bool?
        @Named("notifySubscribers")
        public var notifySubscribers: Bool?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?

        public init(
            part: [String],
            uploadType: String,
            onBehalfOfContentOwnerChannel: String? = nil,
            stabilize: Bool? = nil,
            autoLevels: Bool? = nil,
            notifySubscribers: Bool? = nil,
            onBehalfOfContentOwner: String? = nil
        ) {
            self.part = part
            self.uploadType = uploadType
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.stabilize = stabilize
            self.autoLevels = autoLevels
            self.notifySubscribers = notifySubscribers
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
        }
    }
}
