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
import JSON

extension GoogleYouTubeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VideoCategories: VideoCategories.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GoogleYouTubeContracts.API.VideoCategories.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoCategoryListResponse
        }
    }
}

extension GoogleYouTubeContracts.API.VideoCategories: HTTP.Interface {}

extension GoogleYouTubeContracts.API.VideoCategories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/videoCategories"
        HTTP.Query.form(GoogleYouTubeContracts.API.VideoCategories.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.VideoCategories {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.VideoCategories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        public var hl: String?
        public var id: [String]?
        @Named("regionCode")
        public var regionCode: String?
        public var fields: String?

        public init(part: [String], hl: String? = nil, id: [String]? = nil, regionCode: String? = nil, fields: String? = nil) {
            self.part = part
            self.hl = hl
            self.id = id
            self.regionCode = regionCode
            self.fields = fields
        }
    }
}
