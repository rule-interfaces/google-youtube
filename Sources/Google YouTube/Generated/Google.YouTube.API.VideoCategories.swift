import Coder_Macros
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
    public struct VideoCategories: VideoCategories.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.VideoCategories.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoCategoryListResponse
        }
    }
}

extension Google.YouTube.API.VideoCategories: HTTP.Interface {}

extension Google.YouTube.API.VideoCategories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/videoCategories"
        HTTP.Query.form(Google.YouTube.API.VideoCategories.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.VideoCategories {
    public enum Request {}
}

extension Google.YouTube.API.VideoCategories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("regionCode")
        public var regionCode: String?
        public var hl: String?
        public var id: [String]?

        public init(part: [String], regionCode: String? = nil, hl: String? = nil, id: [String]? = nil) {
            self.part = part
            self.regionCode = regionCode
            self.hl = hl
            self.id = id
        }
    }
}
