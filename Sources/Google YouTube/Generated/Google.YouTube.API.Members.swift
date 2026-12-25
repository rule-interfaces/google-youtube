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
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.Members.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.MemberListResponse
        }
    }
}

extension Google.YouTube.API.Members: HTTP.Interface {}

extension Google.YouTube.API.Members.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/members"
        HTTP.Query.form(Google.YouTube.API.Members.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.Members {
    public enum Request {}
}

extension Google.YouTube.API.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("maxResults")
        public var maxResults: Int64?
        @Named("pageToken")
        public var pageToken: String?
        public var mode: Google.YouTube.API.Members.Request.GetQuery.Mode?
        @Named("filterByMemberChannelId")
        public var filterByMemberChannelId: String?
        @Named("hasAccessToLevel")
        public var hasAccessToLevel: String?

        public init(
            part: [String],
            maxResults: Int64? = nil,
            pageToken: String? = nil,
            mode: Google.YouTube.API.Members.Request.GetQuery.Mode? = nil,
            filterByMemberChannelId: String? = nil,
            hasAccessToLevel: String? = nil
        ) {
            self.part = part
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.mode = mode
            self.filterByMemberChannelId = filterByMemberChannelId
            self.hasAccessToLevel = hasAccessToLevel
        }
    }
}

extension Google.YouTube.API.Members.Request.GetQuery {
    public enum Mode: String, Hashable, Sendable, Form.Coded {
        case listMembersModeUnknown
        case updates
        case allCurrent = "all_current"
    }
}
