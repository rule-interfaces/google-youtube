public import Form
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension GoogleYouTubeContracts.API.Videos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rate: Rate.Interface, Sendable {
        public protocol Interface {
            func create(_ query: GoogleYouTubeContracts.API.Videos.Rate.Request.CreateQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension GoogleYouTubeContracts.API.Videos.Rate: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Videos.Rate.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/videos/rate"
        HTTP.Query.form(GoogleYouTubeContracts.API.Videos.Rate.Request.CreateQuery.self)
    }
}

extension GoogleYouTubeContracts.API.Videos.Rate {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Videos.Rate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var id: String
        public var rating: GoogleYouTubeContracts.API.Videos.Rate.Request.CreateQuery.Rating

        public init(id: String, rating: GoogleYouTubeContracts.API.Videos.Rate.Request.CreateQuery.Rating) {
            self.id = id
            self.rating = rating
        }
    }
}

extension GoogleYouTubeContracts.API.Videos.Rate.Request.CreateQuery.Rating {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.Videos.Rate.Request.CreateQuery {
    public enum Rating: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case like
        case dislike
    }
}
