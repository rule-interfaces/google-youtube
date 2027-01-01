public import Form
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleYouTubeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MembershipsLevels: MembershipsLevels.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GoogleYouTubeContracts.API.MembershipsLevels.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.MembershipsLevelListResponse
        }
    }
}

extension GoogleYouTubeContracts.API.MembershipsLevels: HTTP.Interface {}

extension GoogleYouTubeContracts.API.MembershipsLevels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/membershipsLevels"
        HTTP.Query.form(GoogleYouTubeContracts.API.MembershipsLevels.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.MembershipsLevels {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.MembershipsLevels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        public var fields: String?

        public init(part: [String], fields: String? = nil) {
            self.part = part
            self.fields = fields
        }
    }
}
