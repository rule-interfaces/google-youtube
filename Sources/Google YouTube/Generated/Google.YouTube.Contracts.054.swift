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
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GoogleYouTubeContracts.API.Members.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.MemberListResponse
        }
    }
}

extension GoogleYouTubeContracts.API.Members: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/members"
        HTTP.Query.form(GoogleYouTubeContracts.API.Members.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.Members {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("filterByMemberChannelId")
        public var filterByMemberChannelId: String?
        @Named("hasAccessToLevel")
        public var hasAccessToLevel: String?
        @Named("maxResults")
        public var maxResults: UInt32?
        public var mode: GoogleYouTubeContracts.API.Members.Request.ListQuery.Mode?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(
            part: [String],
            filterByMemberChannelId: String? = nil,
            hasAccessToLevel: String? = nil,
            maxResults: UInt32? = nil,
            mode: GoogleYouTubeContracts.API.Members.Request.ListQuery.Mode? = nil,
            pageToken: String? = nil,
            fields: String? = nil
        ) {
            self.part = part
            self.filterByMemberChannelId = filterByMemberChannelId
            self.hasAccessToLevel = hasAccessToLevel
            self.maxResults = maxResults
            self.mode = mode
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.Members.Request.ListQuery.Mode {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.Members.Request.ListQuery {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case listMembersModeUnknown
        case updates
        case allCurrent = "all_current"
    }
}
