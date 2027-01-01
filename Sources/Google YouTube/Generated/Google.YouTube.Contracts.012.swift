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
import JSON

extension GoogleYouTubeContracts.API.Videos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GetRating: GetRating.Interface, Sendable {
        public protocol Interface {
            func get(_ query: GoogleYouTubeContracts.API.Videos.GetRating.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoGetRatingResponse
        }
    }
}

extension GoogleYouTubeContracts.API.Videos.GetRating: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Videos.GetRating.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/videos/getRating"
        HTTP.Query.form(GoogleYouTubeContracts.API.Videos.GetRating.Request.GetQuery.self)
    }
}

extension GoogleYouTubeContracts.API.Videos.GetRating {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Videos.GetRating.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: [String]
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var fields: String?

        public init(id: [String], onBehalfOfContentOwner: String? = nil, fields: String? = nil) {
            self.id = id
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.fields = fields
        }
    }
}
