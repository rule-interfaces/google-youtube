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
    public struct Videos: Videos.Interface, Sendable {
        public protocol Interface {
            var getRating: Google.YouTube.API.Videos.GetRating { get }
            var upload: Google.YouTube.API.Videos.Upload { get }
            var rate: Google.YouTube.API.Videos.Rate { get }
            var reportAbuse: Google.YouTube.API.Videos.ReportAbuse { get }
            func get(_ query: Google.YouTube.API.Videos.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoListResponse
            func create(_ query: Google.YouTube.API.Videos.Request.CreateQuery, _ request: Google.YouTube.API.Videos.Request.Create) async throws(Google.YouTube.Failure) -> Google.YouTube.Video
            func replace(_ query: Google.YouTube.API.Videos.Request.ReplaceQuery, _ request: Google.YouTube.API.Videos.Request.Replace) async throws(Google.YouTube.Failure) -> Google.YouTube.Video
            func delete(_ query: Google.YouTube.API.Videos.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension Google.YouTube.API.Videos: HTTP.Interface {}

extension Google.YouTube.API.Videos.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/videos"
        HTTP.Query.form(Google.YouTube.API.Videos.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.Videos.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/videos"
        HTTP.Query.form(Google.YouTube.API.Videos.Request.CreateQuery.self)
        HTTP.Body.json(Google.YouTube.API.Videos.Request.Create.self)
    }
}

extension Google.YouTube.API.Videos.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "youtube/v3/videos"
        HTTP.Query.form(Google.YouTube.API.Videos.Request.ReplaceQuery.self)
        HTTP.Body.json(Google.YouTube.API.Videos.Request.Replace.self)
    }
}

extension Google.YouTube.API.Videos.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/videos"
        HTTP.Query.form(Google.YouTube.API.Videos.Request.DeleteQuery.self)
    }
}

extension Google.YouTube.API.Videos {
    public enum Request {}
}

extension Google.YouTube.API.Videos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        public var chart: Google.YouTube.API.Videos.Request.GetQuery.Chart?
        public var hl: String?
        public var id: [String]?
        public var locale: String?
        @Named("maxHeight")
        public var maxHeight: Int64?
        @Named("maxResults")
        public var maxResults: Int64?
        @Named("maxWidth")
        public var maxWidth: Int64?
        @Named("myRating")
        public var myRating: Google.YouTube.API.Videos.Request.GetQuery.MyRating?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("pageToken")
        public var pageToken: String?
        @Named("regionCode")
        public var regionCode: String?
        @Named("videoCategoryId")
        public var videoCategoryId: String?

        public init(
            part: [String],
            chart: Google.YouTube.API.Videos.Request.GetQuery.Chart? = nil,
            hl: String? = nil,
            id: [String]? = nil,
            locale: String? = nil,
            maxHeight: Int64? = nil,
            maxResults: Int64? = nil,
            maxWidth: Int64? = nil,
            myRating: Google.YouTube.API.Videos.Request.GetQuery.MyRating? = nil,
            onBehalfOfContentOwner: String? = nil,
            pageToken: String? = nil,
            regionCode: String? = nil,
            videoCategoryId: String? = nil
        ) {
            self.part = part
            self.chart = chart
            self.hl = hl
            self.id = id
            self.locale = locale
            self.maxHeight = maxHeight
            self.maxResults = maxResults
            self.maxWidth = maxWidth
            self.myRating = myRating
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.pageToken = pageToken
            self.regionCode = regionCode
            self.videoCategoryId = videoCategoryId
        }
    }
}

extension Google.YouTube.API.Videos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("autoLevels")
        public var autoLevels: Bool?
        @Named("notifySubscribers")
        public var notifySubscribers: Bool?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        public var stabilize: Bool?

        public init(
            part: [String],
            autoLevels: Bool? = nil,
            notifySubscribers: Bool? = nil,
            onBehalfOfContentOwner: String? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            stabilize: Bool? = nil
        ) {
            self.part = part
            self.autoLevels = autoLevels
            self.notifySubscribers = notifySubscribers
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.stabilize = stabilize
        }
    }
}

extension Google.YouTube.API.Videos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("ageGating")
        public var ageGating: Google.YouTube.VideoAgeGating?
        @Named("brandPartner")
        public var brandPartner: Google.YouTube.BrandPartner?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.VideoContentDetails?
        public var etag: String?
        @Named("fileDetails")
        public var fileDetails: Google.YouTube.VideoFileDetails?
        public var id: String?
        public var kind: String?
        @Named("liveStreamingDetails")
        public var liveStreamingDetails: Google.YouTube.VideoLiveStreamingDetails?
        public var localizations: [String: Google.YouTube.VideoLocalization]?
        @Named("monetizationDetails")
        public var monetizationDetails: Google.YouTube.VideoMonetizationDetails?
        @Named("paidProductPlacementDetails")
        public var paidProductPlacementDetails: Google.YouTube.VideoPaidProductPlacementDetails?
        public var player: Google.YouTube.VideoPlayer?
        @Named("processingDetails")
        public var processingDetails: Google.YouTube.VideoProcessingDetails?
        @Named("projectDetails")
        public var projectDetails: JSON?
        @Named("recordingDetails")
        public var recordingDetails: Google.YouTube.VideoRecordingDetails?
        public var snippet: Google.YouTube.VideoSnippet?
        public var statistics: Google.YouTube.VideoStatistics?
        public var status: Google.YouTube.VideoStatus?
        public var suggestions: Google.YouTube.VideoSuggestions?
        @Named("topicDetails")
        public var topicDetails: Google.YouTube.VideoTopicDetails?

        public init(
            ageGating: Google.YouTube.VideoAgeGating? = nil,
            brandPartner: Google.YouTube.BrandPartner? = nil,
            contentDetails: Google.YouTube.VideoContentDetails? = nil,
            etag: String? = nil,
            fileDetails: Google.YouTube.VideoFileDetails? = nil,
            id: String? = nil,
            kind: String? = nil,
            liveStreamingDetails: Google.YouTube.VideoLiveStreamingDetails? = nil,
            localizations: [String: Google.YouTube.VideoLocalization]? = nil,
            monetizationDetails: Google.YouTube.VideoMonetizationDetails? = nil,
            paidProductPlacementDetails: Google.YouTube.VideoPaidProductPlacementDetails? = nil,
            player: Google.YouTube.VideoPlayer? = nil,
            processingDetails: Google.YouTube.VideoProcessingDetails? = nil,
            projectDetails: JSON? = nil,
            recordingDetails: Google.YouTube.VideoRecordingDetails? = nil,
            snippet: Google.YouTube.VideoSnippet? = nil,
            statistics: Google.YouTube.VideoStatistics? = nil,
            status: Google.YouTube.VideoStatus? = nil,
            suggestions: Google.YouTube.VideoSuggestions? = nil,
            topicDetails: Google.YouTube.VideoTopicDetails? = nil
        ) {
            self.ageGating = ageGating
            self.brandPartner = brandPartner
            self.contentDetails = contentDetails
            self.etag = etag
            self.fileDetails = fileDetails
            self.id = id
            self.kind = kind
            self.liveStreamingDetails = liveStreamingDetails
            self.localizations = localizations
            self.monetizationDetails = monetizationDetails
            self.paidProductPlacementDetails = paidProductPlacementDetails
            self.player = player
            self.processingDetails = processingDetails
            self.projectDetails = projectDetails
            self.recordingDetails = recordingDetails
            self.snippet = snippet
            self.statistics = statistics
            self.status = status
            self.suggestions = suggestions
            self.topicDetails = topicDetails
        }
    }
}

extension Google.YouTube.API.Videos.Request {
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
}

extension Google.YouTube.API.Videos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("ageGating")
        public var ageGating: Google.YouTube.VideoAgeGating?
        @Named("brandPartner")
        public var brandPartner: Google.YouTube.BrandPartner?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.VideoContentDetails?
        public var etag: String?
        @Named("fileDetails")
        public var fileDetails: Google.YouTube.VideoFileDetails?
        public var id: String?
        public var kind: String?
        @Named("liveStreamingDetails")
        public var liveStreamingDetails: Google.YouTube.VideoLiveStreamingDetails?
        public var localizations: [String: Google.YouTube.VideoLocalization]?
        @Named("monetizationDetails")
        public var monetizationDetails: Google.YouTube.VideoMonetizationDetails?
        @Named("paidProductPlacementDetails")
        public var paidProductPlacementDetails: Google.YouTube.VideoPaidProductPlacementDetails?
        public var player: Google.YouTube.VideoPlayer?
        @Named("processingDetails")
        public var processingDetails: Google.YouTube.VideoProcessingDetails?
        @Named("projectDetails")
        public var projectDetails: JSON?
        @Named("recordingDetails")
        public var recordingDetails: Google.YouTube.VideoRecordingDetails?
        public var snippet: Google.YouTube.VideoSnippet?
        public var statistics: Google.YouTube.VideoStatistics?
        public var status: Google.YouTube.VideoStatus?
        public var suggestions: Google.YouTube.VideoSuggestions?
        @Named("topicDetails")
        public var topicDetails: Google.YouTube.VideoTopicDetails?

        public init(
            ageGating: Google.YouTube.VideoAgeGating? = nil,
            brandPartner: Google.YouTube.BrandPartner? = nil,
            contentDetails: Google.YouTube.VideoContentDetails? = nil,
            etag: String? = nil,
            fileDetails: Google.YouTube.VideoFileDetails? = nil,
            id: String? = nil,
            kind: String? = nil,
            liveStreamingDetails: Google.YouTube.VideoLiveStreamingDetails? = nil,
            localizations: [String: Google.YouTube.VideoLocalization]? = nil,
            monetizationDetails: Google.YouTube.VideoMonetizationDetails? = nil,
            paidProductPlacementDetails: Google.YouTube.VideoPaidProductPlacementDetails? = nil,
            player: Google.YouTube.VideoPlayer? = nil,
            processingDetails: Google.YouTube.VideoProcessingDetails? = nil,
            projectDetails: JSON? = nil,
            recordingDetails: Google.YouTube.VideoRecordingDetails? = nil,
            snippet: Google.YouTube.VideoSnippet? = nil,
            statistics: Google.YouTube.VideoStatistics? = nil,
            status: Google.YouTube.VideoStatus? = nil,
            suggestions: Google.YouTube.VideoSuggestions? = nil,
            topicDetails: Google.YouTube.VideoTopicDetails? = nil
        ) {
            self.ageGating = ageGating
            self.brandPartner = brandPartner
            self.contentDetails = contentDetails
            self.etag = etag
            self.fileDetails = fileDetails
            self.id = id
            self.kind = kind
            self.liveStreamingDetails = liveStreamingDetails
            self.localizations = localizations
            self.monetizationDetails = monetizationDetails
            self.paidProductPlacementDetails = paidProductPlacementDetails
            self.player = player
            self.processingDetails = processingDetails
            self.projectDetails = projectDetails
            self.recordingDetails = recordingDetails
            self.snippet = snippet
            self.statistics = statistics
            self.status = status
            self.suggestions = suggestions
            self.topicDetails = topicDetails
        }
    }
}

extension Google.YouTube.API.Videos.Request {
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

extension Google.YouTube.API.Videos.Request.GetQuery {
    public enum Chart: String, Hashable, Sendable, Form.Coded {
        case chartUnspecified
        case mostPopular
    }
}

extension Google.YouTube.API.Videos.Request.GetQuery {
    public enum MyRating: String, Hashable, Sendable, Form.Coded {
        case none
        case like
        case dislike
    }
}
