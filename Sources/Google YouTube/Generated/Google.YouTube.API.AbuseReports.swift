import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Google.YouTube.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AbuseReports: AbuseReports.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: Google.YouTube.API.AbuseReports.Request.CreateQuery,
                _ request: Google.YouTube.API.AbuseReports.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.AbuseReport
        }
    }
}

extension Google.YouTube.API.AbuseReports: HTTP.Interface {}

extension Google.YouTube.API.AbuseReports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/abuseReports"
        HTTP.Query.form(Google.YouTube.API.AbuseReports.Request.CreateQuery.self)
        HTTP.Body.json(Google.YouTube.API.AbuseReports.Request.Create.self)
    }
}

extension Google.YouTube.API.AbuseReports {
    public enum Request {}
}

extension Google.YouTube.API.AbuseReports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]

        public init(part: [String]) {
            self.part = part
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var subject: Google.YouTube.Entity?
        public var description: String?
        @Named("relatedEntities")
        public var relatedEntities: [Google.YouTube.RelatedEntity]?
        @Named("abuseTypes")
        public var abuseTypes: [Google.YouTube.AbuseType]?

        public init(subject: Google.YouTube.Entity? = nil, description: String? = nil, relatedEntities: [Google.YouTube.RelatedEntity]? = nil, abuseTypes: [Google.YouTube.AbuseType]? = nil) {
            self.subject = subject
            self.description = description
            self.relatedEntities = relatedEntities
            self.abuseTypes = abuseTypes
        }
    }
}
