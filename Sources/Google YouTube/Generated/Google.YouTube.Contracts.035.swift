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
    public struct ChannelSections: ChannelSections.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GoogleYouTubeContracts.API.ChannelSections.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelSectionListResponse
            func create(
                _ query: GoogleYouTubeContracts.API.ChannelSections.Request.CreateQuery,
                _ request: GoogleYouTubeContracts.API.ChannelSections.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelSection
            func replace(
                _ query: GoogleYouTubeContracts.API.ChannelSections.Request.ReplaceQuery,
                _ request: GoogleYouTubeContracts.API.ChannelSections.Request.Replace
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelSection
            func delete(_ query: GoogleYouTubeContracts.API.ChannelSections.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension GoogleYouTubeContracts.API.ChannelSections: HTTP.Interface {}

extension GoogleYouTubeContracts.API.ChannelSections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/channelSections"
        HTTP.Query.form(GoogleYouTubeContracts.API.ChannelSections.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.ChannelSections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/channelSections"
        HTTP.Query.form(GoogleYouTubeContracts.API.ChannelSections.Request.CreateQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.ChannelSections.Request.Create.self)
    }
}

extension GoogleYouTubeContracts.API.ChannelSections.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "youtube/v3/channelSections"
        HTTP.Query.form(GoogleYouTubeContracts.API.ChannelSections.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.ChannelSections.Request.Replace.self)
    }
}

extension GoogleYouTubeContracts.API.ChannelSections.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/channelSections"
        HTTP.Query.form(GoogleYouTubeContracts.API.ChannelSections.Request.DeleteQuery.self)
    }
}

extension GoogleYouTubeContracts.API.ChannelSections {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.ChannelSections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("channelId")
        public var channelId: String?
        public var hl: String?
        public var id: [String]?
        public var mine: Bool?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var fields: String?

        public init(part: [String], channelId: String? = nil, hl: String? = nil, id: [String]? = nil, mine: Bool? = nil, onBehalfOfContentOwner: String? = nil, fields: String? = nil) {
            self.part = part
            self.channelId = channelId
            self.hl = hl
            self.id = id
            self.mine = mine
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.ChannelSections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        public var fields: String?

        public init(part: [String], onBehalfOfContentOwner: String? = nil, onBehalfOfContentOwnerChannel: String? = nil, fields: String? = nil) {
            self.part = part
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.ChannelSections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.ChannelSectionContentDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var localizations: [String: Google.YouTube.ChannelSectionLocalization]?
        public var snippet: Google.YouTube.ChannelSectionSnippet?
        public var targeting: Google.YouTube.ChannelSectionTargeting?

        public init(
            contentDetails: Google.YouTube.ChannelSectionContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            localizations: [String: Google.YouTube.ChannelSectionLocalization]? = nil,
            snippet: Google.YouTube.ChannelSectionSnippet? = nil,
            targeting: Google.YouTube.ChannelSectionTargeting? = nil
        ) {
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.localizations = localizations
            self.snippet = snippet
            self.targeting = targeting
        }
    }
}

extension GoogleYouTubeContracts.API.ChannelSections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var fields: String?

        public init(part: [String], onBehalfOfContentOwner: String? = nil, fields: String? = nil) {
            self.part = part
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.ChannelSections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.ChannelSectionContentDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var localizations: [String: Google.YouTube.ChannelSectionLocalization]?
        public var snippet: Google.YouTube.ChannelSectionSnippet?
        public var targeting: Google.YouTube.ChannelSectionTargeting?

        public init(
            contentDetails: Google.YouTube.ChannelSectionContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            localizations: [String: Google.YouTube.ChannelSectionLocalization]? = nil,
            snippet: Google.YouTube.ChannelSectionSnippet? = nil,
            targeting: Google.YouTube.ChannelSectionTargeting? = nil
        ) {
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.localizations = localizations
            self.snippet = snippet
            self.targeting = targeting
        }
    }
}

extension GoogleYouTubeContracts.API.ChannelSections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var id: String
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?

        public init(id: String, onBehalfOfContentOwner: String? = nil) {
            self.id = id
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
        }
    }
}
