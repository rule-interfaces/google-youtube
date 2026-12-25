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
    public struct ChannelSections: ChannelSections.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.ChannelSections.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelSectionListResponse
            func create(
                _ query: Google.YouTube.API.ChannelSections.Request.CreateQuery,
                _ request: Google.YouTube.API.ChannelSections.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelSection
            func replace(
                _ query: Google.YouTube.API.ChannelSections.Request.ReplaceQuery,
                _ request: Google.YouTube.API.ChannelSections.Request.Replace
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelSection
            func delete(_ query: Google.YouTube.API.ChannelSections.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension Google.YouTube.API.ChannelSections: HTTP.Interface {}

extension Google.YouTube.API.ChannelSections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/channelSections"
        HTTP.Query.form(Google.YouTube.API.ChannelSections.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.ChannelSections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/channelSections"
        HTTP.Query.form(Google.YouTube.API.ChannelSections.Request.CreateQuery.self)
        HTTP.Body.json(Google.YouTube.API.ChannelSections.Request.Create.self)
    }
}

extension Google.YouTube.API.ChannelSections.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "youtube/v3/channelSections"
        HTTP.Query.form(Google.YouTube.API.ChannelSections.Request.ReplaceQuery.self)
        HTTP.Body.json(Google.YouTube.API.ChannelSections.Request.Replace.self)
    }
}

extension Google.YouTube.API.ChannelSections.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/channelSections"
        HTTP.Query.form(Google.YouTube.API.ChannelSections.Request.DeleteQuery.self)
    }
}

extension Google.YouTube.API.ChannelSections {
    public enum Request {}
}

extension Google.YouTube.API.ChannelSections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        public var id: [String]?
        public var mine: Bool?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var hl: String?
        @Named("channelId")
        public var channelId: String?

        public init(part: [String], id: [String]? = nil, mine: Bool? = nil, onBehalfOfContentOwner: String? = nil, hl: String? = nil, channelId: String? = nil) {
            self.part = part
            self.id = id
            self.mine = mine
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.hl = hl
            self.channelId = channelId
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?

        public init(part: [String], onBehalfOfContentOwnerChannel: String? = nil, onBehalfOfContentOwner: String? = nil) {
            self.part = part
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var localizations: [String: Google.YouTube.ChannelSectionLocalization]?
        public var snippet: Google.YouTube.ChannelSectionSnippet?
        public var kind: String?
        public var etag: String?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.ChannelSectionContentDetails?
        public var targeting: Google.YouTube.ChannelSectionTargeting?
        public var id: String?

        public init(
            localizations: [String: Google.YouTube.ChannelSectionLocalization]? = nil,
            snippet: Google.YouTube.ChannelSectionSnippet? = nil,
            kind: String? = nil,
            etag: String? = nil,
            contentDetails: Google.YouTube.ChannelSectionContentDetails? = nil,
            targeting: Google.YouTube.ChannelSectionTargeting? = nil,
            id: String? = nil
        ) {
            self.localizations = localizations
            self.snippet = snippet
            self.kind = kind
            self.etag = etag
            self.contentDetails = contentDetails
            self.targeting = targeting
            self.id = id
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?

        public init(part: [String], onBehalfOfContentOwner: String? = nil) {
            self.part = part
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var localizations: [String: Google.YouTube.ChannelSectionLocalization]?
        public var snippet: Google.YouTube.ChannelSectionSnippet?
        public var kind: String?
        public var etag: String?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.ChannelSectionContentDetails?
        public var targeting: Google.YouTube.ChannelSectionTargeting?
        public var id: String?

        public init(
            localizations: [String: Google.YouTube.ChannelSectionLocalization]? = nil,
            snippet: Google.YouTube.ChannelSectionSnippet? = nil,
            kind: String? = nil,
            etag: String? = nil,
            contentDetails: Google.YouTube.ChannelSectionContentDetails? = nil,
            targeting: Google.YouTube.ChannelSectionTargeting? = nil,
            id: String? = nil
        ) {
            self.localizations = localizations
            self.snippet = snippet
            self.kind = kind
            self.etag = etag
            self.contentDetails = contentDetails
            self.targeting = targeting
            self.id = id
        }
    }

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
