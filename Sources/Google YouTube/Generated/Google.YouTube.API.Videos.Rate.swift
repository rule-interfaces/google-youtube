public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Google.YouTube.API.Videos {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rate: Rate.Interface, Sendable {
        public protocol Interface {
            func create(_ query: Google.YouTube.API.Videos.Rate.Request.CreateQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension Google.YouTube.API.Videos.Rate: HTTP.Interface {}

extension Google.YouTube.API.Videos.Rate.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/videos/rate"
        HTTP.Query.form(Google.YouTube.API.Videos.Rate.Request.CreateQuery.self)
    }
}

extension Google.YouTube.API.Videos.Rate {
    public enum Request {}
}

extension Google.YouTube.API.Videos.Rate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var rating: Google.YouTube.API.Videos.Rate.Request.CreateQuery.Rating
        public var id: String

        public init(rating: Google.YouTube.API.Videos.Rate.Request.CreateQuery.Rating, id: String) {
            self.rating = rating
            self.id = id
        }
    }
}

extension Google.YouTube.API.Videos.Rate.Request.CreateQuery {
    public enum Rating: String, Hashable, Sendable, Form.Coded {
        case none
        case like
        case dislike
    }
}
