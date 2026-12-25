public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Google.YouTube.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MembershipsLevels: MembershipsLevels.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.MembershipsLevels.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.MembershipsLevelListResponse
        }
    }
}

extension Google.YouTube.API.MembershipsLevels: HTTP.Interface {}

extension Google.YouTube.API.MembershipsLevels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/membershipsLevels"
        HTTP.Query.form(Google.YouTube.API.MembershipsLevels.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.MembershipsLevels {
    public enum Request {}
}

extension Google.YouTube.API.MembershipsLevels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]

        public init(part: [String]) {
            self.part = part
        }
    }
}
