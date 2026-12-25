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

extension Google.YouTube.API.Videos {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReportAbuse: ReportAbuse.Interface, Sendable {
        public protocol Interface {
            func create(_ query: Google.YouTube.API.Videos.ReportAbuse.Request.CreateQuery, _ request: Google.YouTube.API.Videos.ReportAbuse.Request.Create) async throws(Google.YouTube.Failure)
        }
    }
}

extension Google.YouTube.API.Videos.ReportAbuse: HTTP.Interface {}

extension Google.YouTube.API.Videos.ReportAbuse.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/videos/reportAbuse"
        HTTP.Query.form(Google.YouTube.API.Videos.ReportAbuse.Request.CreateQuery.self)
        HTTP.Body.json(Google.YouTube.API.Videos.ReportAbuse.Request.Create.self)
    }
}

extension Google.YouTube.API.Videos.ReportAbuse {
    public enum Request {}
}

extension Google.YouTube.API.Videos.ReportAbuse.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?

        public init(onBehalfOfContentOwner: String? = nil) {
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
        }
    }
}

extension Google.YouTube.API.Videos.ReportAbuse.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var comments: String?
        public var language: String?
        @Named("reasonId")
        public var reasonId: String?
        @Named("secondaryReasonId")
        public var secondaryReasonId: String?
        @Named("videoId")
        public var videoId: String?

        public init(comments: String? = nil, language: String? = nil, reasonId: String? = nil, secondaryReasonId: String? = nil, videoId: String? = nil) {
            self.comments = comments
            self.language = language
            self.reasonId = reasonId
            self.secondaryReasonId = secondaryReasonId
            self.videoId = videoId
        }
    }
}
