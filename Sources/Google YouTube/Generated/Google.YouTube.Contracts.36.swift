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
    public struct Tests: Tests.Interface, Sendable {
        public protocol Interface {
            func create(_ query: Google.YouTube.API.Tests.Request.CreateQuery, _ request: Google.YouTube.API.Tests.Request.Create) async throws(Google.YouTube.Failure) -> Google.YouTube.TestItem
        }
    }
}

extension Google.YouTube.API.Tests: HTTP.Interface {}

extension Google.YouTube.API.Tests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/tests"
        HTTP.Query.form(Google.YouTube.API.Tests.Request.CreateQuery.self)
        HTTP.Body.json(Google.YouTube.API.Tests.Request.Create.self)
    }
}

extension Google.YouTube.API.Tests {
    public enum Request {}
}

extension Google.YouTube.API.Tests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("externalChannelId")
        public var externalChannelId: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?

        public init(part: [String], externalChannelId: String? = nil, onBehalfOfContentOwnerChannel: String? = nil) {
            self.part = part
            self.externalChannelId = externalChannelId
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
        }
    }
}

extension Google.YouTube.API.Tests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        @Named("featuredPart")
        public var featuredPart: Bool?
        public var gaia: String?
        public var id: String?
        public var snippet: JSON?

        public init(etag: String? = nil, featuredPart: Bool? = nil, gaia: String? = nil, id: String? = nil, snippet: JSON? = nil) {
            self.etag = etag
            self.featuredPart = featuredPart
            self.gaia = gaia
            self.id = id
            self.snippet = snippet
        }
    }
}
