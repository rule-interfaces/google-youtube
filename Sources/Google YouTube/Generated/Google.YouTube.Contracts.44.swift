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
    public struct VideosBatchGetStats: VideosBatchGetStats.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.VideosBatchGetStats.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.BatchGetStatsResponse
        }
    }
}

extension Google.YouTube.API.VideosBatchGetStats: HTTP.Interface {}

extension Google.YouTube.API.VideosBatchGetStats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/videos:batchGetStats"
        HTTP.Query.form(Google.YouTube.API.VideosBatchGetStats.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.VideosBatchGetStats {
    public enum Request {}
}

extension Google.YouTube.API.VideosBatchGetStats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: [String]?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var part: [String]?

        public init(id: [String]? = nil, onBehalfOfContentOwner: String? = nil, part: [String]? = nil) {
            self.id = id
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.part = part
        }
    }
}
