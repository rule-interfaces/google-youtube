import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Google.YouTube.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activities: Activities.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.Activities.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.ActivityListResponse
        }
    }
}

extension Google.YouTube.API.Activities: HTTP.Interface {}

extension Google.YouTube.API.Activities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/activities"
        HTTP.Query.form(Google.YouTube.API.Activities.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.Activities {
    public enum Request {}
}

extension Google.YouTube.API.Activities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        public var home: Bool?
        public var mine: Bool?
        @Named("publishedBefore")
        public var publishedBefore: String?
        @Named("publishedAfter")
        public var publishedAfter: String?
        @Named("regionCode")
        public var regionCode: String?
        @Named("pageToken")
        public var pageToken: String?
        @Named("maxResults")
        public var maxResults: Int64?
        @Named("channelId")
        public var channelId: String?

        public init(
            part: [String],
            home: Bool? = nil,
            mine: Bool? = nil,
            publishedBefore: String? = nil,
            publishedAfter: String? = nil,
            regionCode: String? = nil,
            pageToken: String? = nil,
            maxResults: Int64? = nil,
            channelId: String? = nil
        ) {
            self.part = part
            self.home = home
            self.mine = mine
            self.publishedBefore = publishedBefore
            self.publishedAfter = publishedAfter
            self.regionCode = regionCode
            self.pageToken = pageToken
            self.maxResults = maxResults
            self.channelId = channelId
        }
    }
}
