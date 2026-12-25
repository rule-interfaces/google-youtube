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

extension Google.YouTube.API.ChannelBanners.Insert {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func create(_ query: Google.YouTube.API.ChannelBanners.Insert.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelBannerResource
        }
    }
}

extension Google.YouTube.API.ChannelBanners.Insert.Upload: HTTP.Interface {}

extension Google.YouTube.API.ChannelBanners.Insert.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/youtube/v3/channelBanners/insert"
        HTTP.Query.form(Google.YouTube.API.ChannelBanners.Insert.Upload.Request.CreateQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension Google.YouTube.API.ChannelBanners.Insert.Upload {
    public enum Request {}
}

extension Google.YouTube.API.ChannelBanners.Insert.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("uploadType")
        public var uploadType: String
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("channelId")
        public var channelId: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?

        public init(uploadType: String, onBehalfOfContentOwner: String? = nil, channelId: String? = nil, onBehalfOfContentOwnerChannel: String? = nil) {
            self.uploadType = uploadType
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.channelId = channelId
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
        }
    }
}
