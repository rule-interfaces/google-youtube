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
public import JSON
public import JSON_Macros

extension GoogleYouTubeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ThirdPartyLinks: ThirdPartyLinks.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GoogleYouTubeContracts.API.ThirdPartyLinks.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.ThirdPartyLinkListResponse
            func create(
                _ query: GoogleYouTubeContracts.API.ThirdPartyLinks.Request.CreateQuery,
                _ request: GoogleYouTubeContracts.API.ThirdPartyLinks.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.ThirdPartyLink
            func replace(
                _ query: GoogleYouTubeContracts.API.ThirdPartyLinks.Request.ReplaceQuery,
                _ request: GoogleYouTubeContracts.API.ThirdPartyLinks.Request.Replace
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.ThirdPartyLink
            func delete(_ query: GoogleYouTubeContracts.API.ThirdPartyLinks.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension GoogleYouTubeContracts.API.ThirdPartyLinks: HTTP.Interface {}

extension GoogleYouTubeContracts.API.ThirdPartyLinks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/thirdPartyLinks"
        HTTP.Query.form(GoogleYouTubeContracts.API.ThirdPartyLinks.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.ThirdPartyLinks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/thirdPartyLinks"
        HTTP.Query.form(GoogleYouTubeContracts.API.ThirdPartyLinks.Request.CreateQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.ThirdPartyLinks.Request.Create.self)
    }
}

extension GoogleYouTubeContracts.API.ThirdPartyLinks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "youtube/v3/thirdPartyLinks"
        HTTP.Query.form(GoogleYouTubeContracts.API.ThirdPartyLinks.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.ThirdPartyLinks.Request.Replace.self)
    }
}

extension GoogleYouTubeContracts.API.ThirdPartyLinks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/thirdPartyLinks"
        HTTP.Query.form(GoogleYouTubeContracts.API.ThirdPartyLinks.Request.DeleteQuery.self).minimum(1, "part") { $0.part?.count }
    }
}

extension GoogleYouTubeContracts.API.ThirdPartyLinks {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.ThirdPartyLinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("externalChannelId")
        public var externalChannelId: String?
        @Named("linkingToken")
        public var linkingToken: String?
        public var type: GoogleYouTubeContracts.API.ThirdPartyLinks.Request.ListQuery.TypeValue?
        public var fields: String?

        public init(
            part: [String],
            externalChannelId: String? = nil,
            linkingToken: String? = nil,
            type: GoogleYouTubeContracts.API.ThirdPartyLinks.Request.ListQuery.TypeValue? = nil,
            fields: String? = nil
        ) {
            self.part = part
            self.externalChannelId = externalChannelId
            self.linkingToken = linkingToken
            self.type = type
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.ThirdPartyLinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("externalChannelId")
        public var externalChannelId: String?
        public var fields: String?

        public init(part: [String], externalChannelId: String? = nil, fields: String? = nil) {
            self.part = part
            self.externalChannelId = externalChannelId
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.ThirdPartyLinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var kind: String?
        @Named("linkingToken")
        public var linkingToken: String?
        public var snippet: Google.YouTube.ThirdPartyLinkSnippet?
        public var status: Google.YouTube.ThirdPartyLinkStatus?

        public init(etag: String? = nil, kind: String? = nil, linkingToken: String? = nil, snippet: Google.YouTube.ThirdPartyLinkSnippet? = nil, status: Google.YouTube.ThirdPartyLinkStatus? = nil) {
            self.etag = etag
            self.kind = kind
            self.linkingToken = linkingToken
            self.snippet = snippet
            self.status = status
        }
    }
}

extension GoogleYouTubeContracts.API.ThirdPartyLinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("externalChannelId")
        public var externalChannelId: String?
        public var fields: String?

        public init(part: [String], externalChannelId: String? = nil, fields: String? = nil) {
            self.part = part
            self.externalChannelId = externalChannelId
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.ThirdPartyLinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var kind: String?
        @Named("linkingToken")
        public var linkingToken: String?
        public var snippet: Google.YouTube.ThirdPartyLinkSnippet?
        public var status: Google.YouTube.ThirdPartyLinkStatus?

        public init(etag: String? = nil, kind: String? = nil, linkingToken: String? = nil, snippet: Google.YouTube.ThirdPartyLinkSnippet? = nil, status: Google.YouTube.ThirdPartyLinkStatus? = nil) {
            self.etag = etag
            self.kind = kind
            self.linkingToken = linkingToken
            self.snippet = snippet
            self.status = status
        }
    }
}

extension GoogleYouTubeContracts.API.ThirdPartyLinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("linkingToken")
        public var linkingToken: String
        public var type: GoogleYouTubeContracts.API.ThirdPartyLinks.Request.DeleteQuery.TypeValue
        @Named("externalChannelId")
        public var externalChannelId: String?
        public var part: [String]?

        public init(linkingToken: String, type: GoogleYouTubeContracts.API.ThirdPartyLinks.Request.DeleteQuery.TypeValue, externalChannelId: String? = nil, part: [String]? = nil) {
            self.linkingToken = linkingToken
            self.type = type
            self.externalChannelId = externalChannelId
            self.part = part
        }
    }
}

extension GoogleYouTubeContracts.API.ThirdPartyLinks.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.ThirdPartyLinks.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case linkUnspecified
        case channelToStoreLink
        case channelToAffiliateProgramLink
    }
}

extension GoogleYouTubeContracts.API.ThirdPartyLinks.Request.DeleteQuery.TypeValue {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.ThirdPartyLinks.Request.DeleteQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case linkUnspecified
        case channelToStoreLink
        case channelToAffiliateProgramLink
    }
}
