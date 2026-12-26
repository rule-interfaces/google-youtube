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

extension GoogleYouTubeContracts.API.ChannelBanners.Insert {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: GoogleYouTubeContracts.API.ChannelBanners.Insert.Upload.Request.CreateQuery,
                _ request: [Byte]
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelBannerResource
        }
    }
}

extension GoogleYouTubeContracts.API.ChannelBanners.Insert.Upload: HTTP.Interface {}

extension GoogleYouTubeContracts.API.ChannelBanners.Insert.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/youtube/v3/channelBanners/insert"
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Query.form(GoogleYouTubeContracts.API.ChannelBanners.Insert.Upload.Request.CreateQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension GoogleYouTubeContracts.API.ChannelBanners.Insert.Upload {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.ChannelBanners.Insert.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("channelId")
        public var channelId: String?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?

        public init(channelId: String? = nil, onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil) {
            self.channelId = channelId
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
        }
    }
}
