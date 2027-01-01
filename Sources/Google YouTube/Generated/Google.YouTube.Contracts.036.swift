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
    public struct Channels: Channels.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GoogleYouTubeContracts.API.Channels.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelListResponse
            func replace(
                _ query: GoogleYouTubeContracts.API.Channels.Request.ReplaceQuery,
                _ request: GoogleYouTubeContracts.API.Channels.Request.Replace
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.Channel
        }
    }
}

extension GoogleYouTubeContracts.API.Channels: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Channels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/channels"
        HTTP.Query.form(GoogleYouTubeContracts.API.Channels.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.Channels.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "youtube/v3/channels"
        HTTP.Query.form(GoogleYouTubeContracts.API.Channels.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.Channels.Request.Replace.self)
    }
}

extension GoogleYouTubeContracts.API.Channels {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Channels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("categoryId")
        public var categoryId: String?
        @Named("forHandle")
        public var forHandle: String?
        @Named("forUsername")
        public var forUsername: String?
        public var hl: String?
        public var id: [String]?
        @Named("managedByMe")
        public var managedByMe: Bool?
        @Named("maxResults")
        public var maxResults: UInt32?
        public var mine: Bool?
        @Named("mySubscribers")
        public var mySubscribers: Bool?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(
            part: [String],
            categoryId: String? = nil,
            forHandle: String? = nil,
            forUsername: String? = nil,
            hl: String? = nil,
            id: [String]? = nil,
            managedByMe: Bool? = nil,
            maxResults: UInt32? = nil,
            mine: Bool? = nil,
            mySubscribers: Bool? = nil,
            onBehalfOfContentOwner: String? = nil,
            pageToken: String? = nil,
            fields: String? = nil
        ) {
            self.part = part
            self.categoryId = categoryId
            self.forHandle = forHandle
            self.forUsername = forUsername
            self.hl = hl
            self.id = id
            self.managedByMe = managedByMe
            self.maxResults = maxResults
            self.mine = mine
            self.mySubscribers = mySubscribers
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.Channels.Request {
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

extension GoogleYouTubeContracts.API.Channels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("auditDetails")
        public var auditDetails: Google.YouTube.ChannelAuditDetails?
        @Named("brandingSettings")
        public var brandingSettings: Google.YouTube.ChannelBrandingSettings?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.ChannelContentDetails?
        @Named("contentOwnerDetails")
        public var contentOwnerDetails: Google.YouTube.ChannelContentOwnerDetails?
        @Named("conversionPings")
        public var conversionPings: Google.YouTube.ChannelConversionPings?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var localizations: [String: Google.YouTube.ChannelLocalization]?
        public var snippet: Google.YouTube.ChannelSnippet?
        public var statistics: Google.YouTube.ChannelStatistics?
        public var status: Google.YouTube.ChannelStatus?
        @Named("topicDetails")
        public var topicDetails: Google.YouTube.ChannelTopicDetails?

        @inline(never)
        public init(
            auditDetails: Google.YouTube.ChannelAuditDetails? = nil,
            brandingSettings: Google.YouTube.ChannelBrandingSettings? = nil,
            contentDetails: Google.YouTube.ChannelContentDetails? = nil,
            contentOwnerDetails: Google.YouTube.ChannelContentOwnerDetails? = nil,
            conversionPings: Google.YouTube.ChannelConversionPings? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            localizations: [String: Google.YouTube.ChannelLocalization]? = nil,
            snippet: Google.YouTube.ChannelSnippet? = nil,
            statistics: Google.YouTube.ChannelStatistics? = nil,
            status: Google.YouTube.ChannelStatus? = nil,
            topicDetails: Google.YouTube.ChannelTopicDetails? = nil
        ) {
            self.auditDetails = auditDetails
            self.brandingSettings = brandingSettings
            self.contentDetails = contentDetails
            self.contentOwnerDetails = contentOwnerDetails
            self.conversionPings = conversionPings
            self.etag = etag
            self.id = id
            self.kind = kind
            self.localizations = localizations
            self.snippet = snippet
            self.statistics = statistics
            self.status = status
            self.topicDetails = topicDetails
        }
    }
}
