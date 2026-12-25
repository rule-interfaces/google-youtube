import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Google.YouTube.API.Watermarks {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Set: Set.Interface, Sendable {
        public protocol Interface {
            var upload: Google.YouTube.API.Watermarks.Set.Upload { get }
            func create(_ query: Google.YouTube.API.Watermarks.Set.Request.CreateQuery, _ request: Google.YouTube.API.Watermarks.Set.Request.Create) async throws(Google.YouTube.Failure)
        }
    }
}

extension Google.YouTube.API.Watermarks.Set: HTTP.Interface {}

extension Google.YouTube.API.Watermarks.Set.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/watermarks/set"
        HTTP.Query.form(Google.YouTube.API.Watermarks.Set.Request.CreateQuery.self)
        HTTP.Body.json(Google.YouTube.API.Watermarks.Set.Request.Create.self)
    }
}

extension Google.YouTube.API.Watermarks.Set {
    public enum Request {}
}

extension Google.YouTube.API.Watermarks.Set.Request {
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

    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var timing: Google.YouTube.InvideoTiming?
        public var position: Google.YouTube.InvideoPosition?
        @Named("imageUrl")
        public var imageUrl: String?
        @Named("imageBytes")
        public var imageBytes: String?
        @Named("targetChannelId")
        public var targetChannelId: String?

        public init(timing: Google.YouTube.InvideoTiming? = nil, position: Google.YouTube.InvideoPosition? = nil, imageUrl: String? = nil, imageBytes: String? = nil, targetChannelId: String? = nil) {
            self.timing = timing
            self.position = position
            self.imageUrl = imageUrl
            self.imageBytes = imageBytes
            self.targetChannelId = targetChannelId
        }
    }
}
