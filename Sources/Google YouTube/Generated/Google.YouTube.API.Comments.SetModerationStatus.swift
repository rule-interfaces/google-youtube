import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Google.YouTube.API.Comments {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SetModerationStatus: SetModerationStatus.Interface, Sendable {
        public protocol Interface {
            func create(_ query: Google.YouTube.API.Comments.SetModerationStatus.Request.CreateQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension Google.YouTube.API.Comments.SetModerationStatus: HTTP.Interface {}

extension Google.YouTube.API.Comments.SetModerationStatus.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/comments/setModerationStatus"
        HTTP.Query.form(Google.YouTube.API.Comments.SetModerationStatus.Request.CreateQuery.self)
    }
}

extension Google.YouTube.API.Comments.SetModerationStatus {
    public enum Request {}
}

extension Google.YouTube.API.Comments.SetModerationStatus.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var id: [String]
        @Named("moderationStatus")
        public var moderationStatus: Google.YouTube.API.Comments.SetModerationStatus.Request.CreateQuery.ModerationStatus
        @Named("banAuthor")
        public var banAuthor: Bool?

        public init(id: [String], moderationStatus: Google.YouTube.API.Comments.SetModerationStatus.Request.CreateQuery.ModerationStatus, banAuthor: Bool? = nil) {
            self.id = id
            self.moderationStatus = moderationStatus
            self.banAuthor = banAuthor
        }
    }
}

extension Google.YouTube.API.Comments.SetModerationStatus.Request.CreateQuery {
    public enum ModerationStatus: String, Hashable, Sendable, Form.Coded {
        case published
        case heldForReview
        case likelySpam
        case rejected
    }
}
