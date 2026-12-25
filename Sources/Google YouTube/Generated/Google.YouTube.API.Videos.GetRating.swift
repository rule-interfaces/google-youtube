import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Google.YouTube.API.Videos {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GetRating: GetRating.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.Videos.GetRating.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoGetRatingResponse
        }
    }
}

extension Google.YouTube.API.Videos.GetRating: HTTP.Interface {}

extension Google.YouTube.API.Videos.GetRating.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/videos/getRating"
        HTTP.Query.form(Google.YouTube.API.Videos.GetRating.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.Videos.GetRating {
    public enum Request {}
}

extension Google.YouTube.API.Videos.GetRating.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: [String]
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?

        public init(id: [String], onBehalfOfContentOwner: String? = nil) {
            self.id = id
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
        }
    }
}
