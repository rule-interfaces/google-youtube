public import Form
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleYouTubeContracts.API.LiveChat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bans: Bans.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: GoogleYouTubeContracts.API.LiveChat.Bans.Request.CreateQuery,
                _ request: GoogleYouTubeContracts.API.LiveChat.Bans.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatBan
            func delete(_ query: GoogleYouTubeContracts.API.LiveChat.Bans.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Bans: HTTP.Interface {}

extension GoogleYouTubeContracts.API.LiveChat.Bans.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/liveChat/bans"
        HTTP.Query.form(GoogleYouTubeContracts.API.LiveChat.Bans.Request.CreateQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.LiveChat.Bans.Request.Create.self)
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Bans.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/liveChat/bans"
        HTTP.Query.form(GoogleYouTubeContracts.API.LiveChat.Bans.Request.DeleteQuery.self)
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Bans {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.LiveChat.Bans.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        public var fields: String?

        public init(part: [String], fields: String? = nil) {
            self.part = part
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Bans.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.LiveChatBanSnippet?

        public init(etag: String? = nil, id: String? = nil, kind: String? = nil, snippet: Google.YouTube.LiveChatBanSnippet? = nil) {
            self.etag = etag
            self.id = id
            self.kind = kind
            self.snippet = snippet
        }
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Bans.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
