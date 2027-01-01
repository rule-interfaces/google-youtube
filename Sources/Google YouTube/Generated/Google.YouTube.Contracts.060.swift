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
    public struct SuperChatEvents: SuperChatEvents.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GoogleYouTubeContracts.API.SuperChatEvents.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.SuperChatEventListResponse
        }
    }
}

extension GoogleYouTubeContracts.API.SuperChatEvents: HTTP.Interface {}

extension GoogleYouTubeContracts.API.SuperChatEvents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/superChatEvents"
        HTTP.Query.form(GoogleYouTubeContracts.API.SuperChatEvents.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.SuperChatEvents {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.SuperChatEvents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        public var hl: String?
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(part: [String], hl: String? = nil, maxResults: UInt32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.part = part
            self.hl = hl
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}
