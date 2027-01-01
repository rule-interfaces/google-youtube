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

extension GoogleYouTubeContracts.API.Videos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func multipart(
                _ query: GoogleYouTubeContracts.API.Videos.Upload.Request.MultipartQuery,
                _ request: HTTP.Body.Multipart.Related<Google.YouTube.Video>
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.Video
            func create(_ query: GoogleYouTubeContracts.API.Videos.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.Video
        }
    }
}

extension GoogleYouTubeContracts.API.Videos.Upload: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Videos.Upload.Multipart: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/youtube/v3/videos"
        HTTP.Query.Pair("uploadType", "multipart")
        HTTP.Query.form(GoogleYouTubeContracts.API.Videos.Upload.Request.MultipartQuery.self)
        HTTP.Body.related(HTTP.Body.JSON(Google.YouTube.Video.coder))
    }
}

extension GoogleYouTubeContracts.API.Videos.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/youtube/v3/videos"
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Query.form(GoogleYouTubeContracts.API.Videos.Upload.Request.CreateQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension GoogleYouTubeContracts.API.Videos.Upload {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Videos.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MultipartQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("autoLevels")
        public var autoLevels: Bool?
        @Named("notifySubscribers")
        public var notifySubscribers: Bool?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        public var stabilize: Bool?
        public var fields: String?

        public init(
            part: [String],
            autoLevels: Bool? = nil,
            notifySubscribers: Bool? = nil,
            onBehalfOfContentOwner: String? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            stabilize: Bool? = nil,
            fields: String? = nil
        ) {
            self.part = part
            self.autoLevels = autoLevels
            self.notifySubscribers = notifySubscribers
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.stabilize = stabilize
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.Videos.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("autoLevels")
        public var autoLevels: Bool?
        @Named("notifySubscribers")
        public var notifySubscribers: Bool?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        public var stabilize: Bool?
        public var fields: String?

        public init(
            part: [String],
            autoLevels: Bool? = nil,
            notifySubscribers: Bool? = nil,
            onBehalfOfContentOwner: String? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            stabilize: Bool? = nil,
            fields: String? = nil
        ) {
            self.part = part
            self.autoLevels = autoLevels
            self.notifySubscribers = notifySubscribers
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.stabilize = stabilize
            self.fields = fields
        }
    }
}
