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
    public struct Channels: Channels.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.Channels.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelListResponse
            func replace(
                _ query: Google.YouTube.API.Channels.Request.ReplaceQuery,
                _ request: Google.YouTube.API.Channels.Request.Replace
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.Channel
        }
    }
}

extension Google.YouTube.API.Channels: HTTP.Interface {}

extension Google.YouTube.API.Channels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/channels"
        HTTP.Query.form(Google.YouTube.API.Channels.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.Channels.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "youtube/v3/channels"
        HTTP.Query.form(Google.YouTube.API.Channels.Request.ReplaceQuery.self)
        HTTP.Body.json(Google.YouTube.API.Channels.Request.Replace.self)
    }
}

extension Google.YouTube.API.Channels {
    public enum Request {}
}

extension Google.YouTube.API.Channels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("maxResults")
        public var maxResults: Int64?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("forUsername")
        public var forUsername: String?
        @Named("mySubscribers")
        public var mySubscribers: Bool?
        @Named("forHandle")
        public var forHandle: String?
        public var hl: String?
        public var id: [String]?
        public var mine: Bool?
        @Named("pageToken")
        public var pageToken: String?
        @Named("categoryId")
        public var categoryId: String?
        @Named("managedByMe")
        public var managedByMe: Bool?

        public init(
            part: [String],
            maxResults: Int64? = nil,
            onBehalfOfContentOwner: String? = nil,
            forUsername: String? = nil,
            mySubscribers: Bool? = nil,
            forHandle: String? = nil,
            hl: String? = nil,
            id: [String]? = nil,
            mine: Bool? = nil,
            pageToken: String? = nil,
            categoryId: String? = nil,
            managedByMe: Bool? = nil
        ) {
            self.part = part
            self.maxResults = maxResults
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.forUsername = forUsername
            self.mySubscribers = mySubscribers
            self.forHandle = forHandle
            self.hl = hl
            self.id = id
            self.mine = mine
            self.pageToken = pageToken
            self.categoryId = categoryId
            self.managedByMe = managedByMe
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
        @Named("auditDetails")
        public var auditDetails: Google.YouTube.ChannelAuditDetails?
        @Named("topicDetails")
        public var topicDetails: Google.YouTube.ChannelTopicDetails?
        public var id: String?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.ChannelContentDetails?
        public var kind: String?
        public var snippet: Google.YouTube.ChannelSnippet?
        @Named("conversionPings")
        public var conversionPings: Google.YouTube.ChannelConversionPings?
        public var statistics: Google.YouTube.ChannelStatistics?
        public var etag: String?
        public var localizations: [String: Google.YouTube.ChannelLocalization]?
        public var status: Google.YouTube.ChannelStatus?
        @Named("brandingSettings")
        public var brandingSettings: Google.YouTube.ChannelBrandingSettings?
        @Named("contentOwnerDetails")
        public var contentOwnerDetails: Google.YouTube.ChannelContentOwnerDetails?

        public init(
            auditDetails: Google.YouTube.ChannelAuditDetails? = nil,
            topicDetails: Google.YouTube.ChannelTopicDetails? = nil,
            id: String? = nil,
            contentDetails: Google.YouTube.ChannelContentDetails? = nil,
            kind: String? = nil,
            snippet: Google.YouTube.ChannelSnippet? = nil,
            conversionPings: Google.YouTube.ChannelConversionPings? = nil,
            statistics: Google.YouTube.ChannelStatistics? = nil,
            etag: String? = nil,
            localizations: [String: Google.YouTube.ChannelLocalization]? = nil,
            status: Google.YouTube.ChannelStatus? = nil,
            brandingSettings: Google.YouTube.ChannelBrandingSettings? = nil,
            contentOwnerDetails: Google.YouTube.ChannelContentOwnerDetails? = nil
        ) {
            self.auditDetails = auditDetails
            self.topicDetails = topicDetails
            self.id = id
            self.contentDetails = contentDetails
            self.kind = kind
            self.snippet = snippet
            self.conversionPings = conversionPings
            self.statistics = statistics
            self.etag = etag
            self.localizations = localizations
            self.status = status
            self.brandingSettings = brandingSettings
            self.contentOwnerDetails = contentOwnerDetails
        }
    }
}
