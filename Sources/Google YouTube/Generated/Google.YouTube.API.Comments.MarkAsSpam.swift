public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Google.YouTube.API.Comments {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MarkAsSpam: MarkAsSpam.Interface, Sendable {
        public protocol Interface {
            func create(_ query: Google.YouTube.API.Comments.MarkAsSpam.Request.CreateQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension Google.YouTube.API.Comments.MarkAsSpam: HTTP.Interface {}

extension Google.YouTube.API.Comments.MarkAsSpam.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/comments/markAsSpam"
        HTTP.Query.form(Google.YouTube.API.Comments.MarkAsSpam.Request.CreateQuery.self)
    }
}

extension Google.YouTube.API.Comments.MarkAsSpam {
    public enum Request {}
}

extension Google.YouTube.API.Comments.MarkAsSpam.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var id: [String]

        public init(id: [String]) {
            self.id = id
        }
    }
}
