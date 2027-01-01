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
    public struct I18nRegions: I18nRegions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GoogleYouTubeContracts.API.I18nRegions.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.I18nRegionListResponse
        }
    }
}

extension GoogleYouTubeContracts.API.I18nRegions: HTTP.Interface {}

extension GoogleYouTubeContracts.API.I18nRegions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/i18nRegions"
        HTTP.Query.form(GoogleYouTubeContracts.API.I18nRegions.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.I18nRegions {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.I18nRegions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        public var hl: String?
        public var fields: String?

        public init(part: [String], hl: String? = nil, fields: String? = nil) {
            self.part = part
            self.hl = hl
            self.fields = fields
        }
    }
}
