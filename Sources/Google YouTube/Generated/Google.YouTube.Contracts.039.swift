import Coder_Macros
public import Form
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension GoogleYouTubeContracts.API.Comments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SetModerationStatus: SetModerationStatus.Interface, Sendable {
        public protocol Interface {
            func create(_ query: GoogleYouTubeContracts.API.Comments.SetModerationStatus.Request.CreateQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension GoogleYouTubeContracts.API.Comments.SetModerationStatus: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Comments.SetModerationStatus.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/comments/setModerationStatus"
        HTTP.Query.form(GoogleYouTubeContracts.API.Comments.SetModerationStatus.Request.CreateQuery.self)
    }
}

extension GoogleYouTubeContracts.API.Comments.SetModerationStatus {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Comments.SetModerationStatus.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var id: [String]
        @Named("moderationStatus")
        public var moderationStatus: GoogleYouTubeContracts.API.Comments.SetModerationStatus.Request.CreateQuery.ModerationStatus
        @Named("banAuthor")
        public var banAuthor: Bool?

        public init(id: [String], moderationStatus: GoogleYouTubeContracts.API.Comments.SetModerationStatus.Request.CreateQuery.ModerationStatus, banAuthor: Bool? = nil) {
            self.id = id
            self.moderationStatus = moderationStatus
            self.banAuthor = banAuthor
        }
    }
}

extension GoogleYouTubeContracts.API.Comments.SetModerationStatus.Request.CreateQuery.ModerationStatus {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.Comments.SetModerationStatus.Request.CreateQuery {
    public enum ModerationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case published
        case heldForReview
        case likelySpam
        case rejected
    }
}
