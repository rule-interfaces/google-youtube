import Coder_Macros
public import Form
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleYouTubeContracts.API.Videos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReportAbuse: ReportAbuse.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: GoogleYouTubeContracts.API.Videos.ReportAbuse.Request.CreateQuery,
                _ request: GoogleYouTubeContracts.API.Videos.ReportAbuse.Request.Create
            ) async throws(Google.YouTube.Failure)
        }
    }
}

extension GoogleYouTubeContracts.API.Videos.ReportAbuse: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Videos.ReportAbuse.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/videos/reportAbuse"
        HTTP.Query.form(GoogleYouTubeContracts.API.Videos.ReportAbuse.Request.CreateQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.Videos.ReportAbuse.Request.Create.self)
    }
}

extension GoogleYouTubeContracts.API.Videos.ReportAbuse {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Videos.ReportAbuse.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?

        public init(onBehalfOfContentOwner: String? = nil) {
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
        }
    }
}

extension GoogleYouTubeContracts.API.Videos.ReportAbuse.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("reasonId")
        public var reasonId: String
        @Named("videoId")
        public var videoId: String
        public var comments: String?
        public var language: String?
        @Named("secondaryReasonId")
        public var secondaryReasonId: String?

        public init(reasonId: String, videoId: String, comments: String? = nil, language: String? = nil, secondaryReasonId: String? = nil) {
            self.reasonId = reasonId
            self.videoId = videoId
            self.comments = comments
            self.language = language
            self.secondaryReasonId = secondaryReasonId
        }
    }
}
