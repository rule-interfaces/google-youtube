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
    public struct SuperChatEvents: SuperChatEvents.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.SuperChatEvents.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.SuperChatEventListResponse
        }
    }
}

extension Google.YouTube.API.SuperChatEvents: HTTP.Interface {}

extension Google.YouTube.API.SuperChatEvents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/superChatEvents"
        HTTP.Query.form(Google.YouTube.API.SuperChatEvents.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.SuperChatEvents {
    public enum Request {}
}

extension Google.YouTube.API.SuperChatEvents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        public var hl: String?
        @Named("maxResults")
        public var maxResults: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(part: [String], hl: String? = nil, maxResults: Int64? = nil, pageToken: String? = nil) {
            self.part = part
            self.hl = hl
            self.maxResults = maxResults
            self.pageToken = pageToken
        }
    }
}
