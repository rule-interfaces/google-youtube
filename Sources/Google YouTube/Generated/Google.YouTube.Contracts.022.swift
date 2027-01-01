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
public import JSON
public import JSON_Macros

extension GoogleYouTubeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AbuseReports: AbuseReports.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: GoogleYouTubeContracts.API.AbuseReports.Request.CreateQuery,
                _ request: GoogleYouTubeContracts.API.AbuseReports.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.AbuseReport
        }
    }
}

extension GoogleYouTubeContracts.API.AbuseReports: HTTP.Interface {}

extension GoogleYouTubeContracts.API.AbuseReports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/abuseReports"
        HTTP.Query.form(GoogleYouTubeContracts.API.AbuseReports.Request.CreateQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.AbuseReports.Request.Create.self)
    }
}

extension GoogleYouTubeContracts.API.AbuseReports {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.AbuseReports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        public var fields: String?

        public init(part: [String], fields: String? = nil) {
            self.part = part
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.AbuseReports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("abuseTypes")
        public var abuseTypes: [Google.YouTube.AbuseType]?
        public var description: String?
        @Named("relatedEntities")
        public var relatedEntities: [Google.YouTube.RelatedEntity]?
        public var subject: Google.YouTube.Entity?

        public init(abuseTypes: [Google.YouTube.AbuseType]? = nil, description: String? = nil, relatedEntities: [Google.YouTube.RelatedEntity]? = nil, subject: Google.YouTube.Entity? = nil) {
            self.abuseTypes = abuseTypes
            self.description = description
            self.relatedEntities = relatedEntities
            self.subject = subject
        }
    }
}
