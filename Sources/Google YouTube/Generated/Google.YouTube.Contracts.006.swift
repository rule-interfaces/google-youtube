import Coder_Macros
public import Form
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleYouTubeContracts.API.ChannelBanners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Insert: Insert.Interface, Sendable {
        public protocol Interface {
            var upload: GoogleYouTubeContracts.API.ChannelBanners.Insert.Upload { get }
            var resumable: GoogleYouTubeContracts.API.ChannelBanners.Insert.Resumable { get }
            func create(
                _ query: GoogleYouTubeContracts.API.ChannelBanners.Insert.Request.CreateQuery,
                _ request: GoogleYouTubeContracts.API.ChannelBanners.Insert.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelBannerResource
        }
    }
}

extension GoogleYouTubeContracts.API.ChannelBanners.Insert: HTTP.Interface {}

extension GoogleYouTubeContracts.API.ChannelBanners.Insert.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/channelBanners/insert"
        HTTP.Query.form(GoogleYouTubeContracts.API.ChannelBanners.Insert.Request.CreateQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.ChannelBanners.Insert.Request.Create.self)
    }
}

extension GoogleYouTubeContracts.API.ChannelBanners.Insert {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.ChannelBanners.Insert.Request {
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

extension GoogleYouTubeContracts.API.ChannelBanners.Insert.Request {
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
