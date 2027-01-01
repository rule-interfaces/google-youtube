public import Coder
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
    public struct Tests: Tests.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: GoogleYouTubeContracts.API.Tests.Request.CreateQuery,
                _ request: GoogleYouTubeContracts.API.Tests.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.TestItem
        }
    }
}

extension GoogleYouTubeContracts.API.Tests: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Tests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/tests"
        HTTP.Query.form(GoogleYouTubeContracts.API.Tests.Request.CreateQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.Tests.Request.Create.self)
    }
}

extension GoogleYouTubeContracts.API.Tests {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Tests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("externalChannelId")
        public var externalChannelId: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        public var fields: String?

        public init(part: [String], externalChannelId: String? = nil, onBehalfOfContentOwnerChannel: String? = nil, fields: String? = nil) {
            self.part = part
            self.externalChannelId = externalChannelId
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.Tests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        @Named("featuredPart")
        public var featuredPart: Bool?
        public var gaia: Coder::Coder.Text<Int64>?
        public var id: String?
        public var snippet: JSON?

        public init(etag: String? = nil, featuredPart: Bool? = nil, gaia: Coder::Coder.Text<Int64>? = nil, id: String? = nil, snippet: JSON? = nil) {
            self.etag = etag
            self.featuredPart = featuredPart
            self.gaia = gaia
            self.id = id
            self.snippet = snippet
        }
    }
}
