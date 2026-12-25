import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Google.YouTube.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ThirdPartyLinks: ThirdPartyLinks.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.ThirdPartyLinks.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.ThirdPartyLinkListResponse
            func create(
                _ query: Google.YouTube.API.ThirdPartyLinks.Request.CreateQuery,
                _ request: Google.YouTube.API.ThirdPartyLinks.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.ThirdPartyLink
            func replace(
                _ query: Google.YouTube.API.ThirdPartyLinks.Request.ReplaceQuery,
                _ request: Google.YouTube.API.ThirdPartyLinks.Request.Replace
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.ThirdPartyLink
            func delete(_ query: Google.YouTube.API.ThirdPartyLinks.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension Google.YouTube.API.ThirdPartyLinks: HTTP.Interface {}

extension Google.YouTube.API.ThirdPartyLinks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/thirdPartyLinks"
        HTTP.Query.form(Google.YouTube.API.ThirdPartyLinks.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.ThirdPartyLinks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/thirdPartyLinks"
        HTTP.Query.form(Google.YouTube.API.ThirdPartyLinks.Request.CreateQuery.self)
        HTTP.Body.json(Google.YouTube.API.ThirdPartyLinks.Request.Create.self)
    }
}

extension Google.YouTube.API.ThirdPartyLinks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "youtube/v3/thirdPartyLinks"
        HTTP.Query.form(Google.YouTube.API.ThirdPartyLinks.Request.ReplaceQuery.self)
        HTTP.Body.json(Google.YouTube.API.ThirdPartyLinks.Request.Replace.self)
    }
}

extension Google.YouTube.API.ThirdPartyLinks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/thirdPartyLinks"
        HTTP.Query.form(Google.YouTube.API.ThirdPartyLinks.Request.DeleteQuery.self)
    }
}

extension Google.YouTube.API.ThirdPartyLinks {
    public enum Request {}
}

extension Google.YouTube.API.ThirdPartyLinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("externalChannelId")
        public var externalChannelId: String?
        @Named("linkingToken")
        public var linkingToken: String?
        public var type: Google.YouTube.API.ThirdPartyLinks.Request.GetQuery.TypeValue?

        public init(part: [String], externalChannelId: String? = nil, linkingToken: String? = nil, type: Google.YouTube.API.ThirdPartyLinks.Request.GetQuery.TypeValue? = nil) {
            self.part = part
            self.externalChannelId = externalChannelId
            self.linkingToken = linkingToken
            self.type = type
        }
    }
}

extension Google.YouTube.API.ThirdPartyLinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("externalChannelId")
        public var externalChannelId: String?

        public init(part: [String], externalChannelId: String? = nil) {
            self.part = part
            self.externalChannelId = externalChannelId
        }
    }
}

extension Google.YouTube.API.ThirdPartyLinks.Request {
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

extension Google.YouTube.API.ThirdPartyLinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("externalChannelId")
        public var externalChannelId: String?

        public init(part: [String], externalChannelId: String? = nil) {
            self.part = part
            self.externalChannelId = externalChannelId
        }
    }
}

extension Google.YouTube.API.ThirdPartyLinks.Request {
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

extension Google.YouTube.API.ThirdPartyLinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("linkingToken")
        public var linkingToken: String
        public var type: Google.YouTube.API.ThirdPartyLinks.Request.DeleteQuery.TypeValue
        @Named("externalChannelId")
        public var externalChannelId: String?
        public var part: [String]?

        public init(linkingToken: String, type: Google.YouTube.API.ThirdPartyLinks.Request.DeleteQuery.TypeValue, externalChannelId: String? = nil, part: [String]? = nil) {
            self.linkingToken = linkingToken
            self.type = type
            self.externalChannelId = externalChannelId
            self.part = part
        }
    }
}

extension Google.YouTube.API.ThirdPartyLinks.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded {
        case linkUnspecified
        case channelToStoreLink
        case channelToAffiliateProgramLink
    }
}

extension Google.YouTube.API.ThirdPartyLinks.Request.DeleteQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded {
        case linkUnspecified
        case channelToStoreLink
        case channelToAffiliateProgramLink
    }
}
