import Coder_Macros
public import Form
import Form_IETF_RFC_4648
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension GoogleYouTubeContracts.API.Watermarks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Set: GoogleYouTubeContracts.API.Watermarks.Set.Interface, Sendable {
        public protocol Interface {
            var upload: GoogleYouTubeContracts.API.Watermarks.Set.Upload { get }
            var resumable: GoogleYouTubeContracts.API.Watermarks.Set.Resumable { get }
            func create(
                _ query: GoogleYouTubeContracts.API.Watermarks.Set.Request.CreateQuery,
                _ request: GoogleYouTubeContracts.API.Watermarks.Set.Request.Create
            ) async throws(Google.YouTube.Failure)
        }
    }
}

extension GoogleYouTubeContracts.API.Watermarks.Set: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Watermarks.Set.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/watermarks/set"
        HTTP.Query.form(GoogleYouTubeContracts.API.Watermarks.Set.Request.CreateQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.Watermarks.Set.Request.Create.self)
    }
}

extension GoogleYouTubeContracts.API.Watermarks.Set {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Watermarks.Set.Request {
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

extension GoogleYouTubeContracts.API.Watermarks.Set.Request {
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
