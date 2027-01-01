public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension GoogleYouTubeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activities: Activities.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GoogleYouTubeContracts.API.Activities.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.ActivityListResponse
        }
    }
}

extension GoogleYouTubeContracts.API.Activities: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Activities.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/activities"
        HTTP.Query.form(GoogleYouTubeContracts.API.Activities.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.Activities {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Activities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("channelId")
        public var channelId: String?
        public var home: Bool?
        @Named("maxResults")
        public var maxResults: UInt32?
        public var mine: Bool?
        @Named("pageToken")
        public var pageToken: String?
        @Named("publishedAfter")
        public var publishedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("publishedBefore")
        public var publishedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("regionCode")
        public var regionCode: String?
        public var fields: String?

        public init(
            part: [String],
            channelId: String? = nil,
            home: Bool? = nil,
            maxResults: UInt32? = nil,
            mine: Bool? = nil,
            pageToken: String? = nil,
            publishedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            publishedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            regionCode: String? = nil,
            fields: String? = nil
        ) {
            self.part = part
            self.channelId = channelId
            self.home = home
            self.maxResults = maxResults
            self.mine = mine
            self.pageToken = pageToken
            self.publishedAfter = publishedAfter
            self.publishedBefore = publishedBefore
            self.regionCode = regionCode
            self.fields = fields
        }
    }
}
