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
    public struct VideoAbuseReportReasons: VideoAbuseReportReasons.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GoogleYouTubeContracts.API.VideoAbuseReportReasons.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoAbuseReportReasonListResponse
        }
    }
}

extension GoogleYouTubeContracts.API.VideoAbuseReportReasons: HTTP.Interface {}

extension GoogleYouTubeContracts.API.VideoAbuseReportReasons.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/videoAbuseReportReasons"
        HTTP.Query.form(GoogleYouTubeContracts.API.VideoAbuseReportReasons.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.VideoAbuseReportReasons {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.VideoAbuseReportReasons.Request {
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
