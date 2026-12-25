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
            var rate: Google.YouTube.API.Videos.Rate { get }
            var reportAbuse: Google.YouTube.API.Videos.ReportAbuse { get }
            var upload: Google.YouTube.API.Videos.Upload { get }
            var getRating: Google.YouTube.API.Videos.GetRating { get }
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
        public var hl: String?
        @Named("maxResults")
        public var maxResults: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("regionCode")
        public var regionCode: String?
        @Named("videoCategoryId")
        public var videoCategoryId: String?
        public var chart: Google.YouTube.API.Videos.Request.GetQuery.Chart?
        public var locale: String?
        @Named("myRating")
        public var myRating: Google.YouTube.API.Videos.Request.GetQuery.MyRating?
        @Named("maxHeight")
        public var maxHeight: Int64?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("maxWidth")
        public var maxWidth: Int64?
        public var id: [String]?

        public init(
            part: [String],
            hl: String? = nil,
            maxResults: Int64? = nil,
            pageToken: String? = nil,
            regionCode: String? = nil,
            videoCategoryId: String? = nil,
            chart: Google.YouTube.API.Videos.Request.GetQuery.Chart? = nil,
            locale: String? = nil,
            myRating: Google.YouTube.API.Videos.Request.GetQuery.MyRating? = nil,
            maxHeight: Int64? = nil,
            onBehalfOfContentOwner: String? = nil,
            maxWidth: Int64? = nil,
            id: [String]? = nil
        ) {
            self.part = part
            self.hl = hl
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.regionCode = regionCode
            self.videoCategoryId = videoCategoryId
            self.chart = chart
            self.locale = locale
            self.myRating = myRating
            self.maxHeight = maxHeight
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.maxWidth = maxWidth
            self.id = id
        }
    }

    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("onBehalfOfContentOwnerChannel")
        public var onBehalfOfContentOwnerChannel: String?
        public var stabilize: Bool?
        @Named("autoLevels")
        public var autoLevels: Bool?
        @Named("notifySubscribers")
        public var notifySubscribers: Bool?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?

        public init(
            part: [String],
            onBehalfOfContentOwnerChannel: String? = nil,
            stabilize: Bool? = nil,
            autoLevels: Bool? = nil,
            notifySubscribers: Bool? = nil,
            onBehalfOfContentOwner: String? = nil
        ) {
            self.part = part
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.stabilize = stabilize
            self.autoLevels = autoLevels
            self.notifySubscribers = notifySubscribers
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var statistics: Google.YouTube.VideoStatistics?
        public var status: Google.YouTube.VideoStatus?
        public var id: String?
        public var etag: String?
        @Named("recordingDetails")
        public var recordingDetails: Google.YouTube.VideoRecordingDetails?
        public var player: Google.YouTube.VideoPlayer?
        @Named("liveStreamingDetails")
        public var liveStreamingDetails: Google.YouTube.VideoLiveStreamingDetails?
        public var suggestions: Google.YouTube.VideoSuggestions?
        @Named("topicDetails")
        public var topicDetails: Google.YouTube.VideoTopicDetails?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.VideoContentDetails?
        @Named("fileDetails")
        public var fileDetails: Google.YouTube.VideoFileDetails?
        public var localizations: [String: Google.YouTube.VideoLocalization]?
        @Named("monetizationDetails")
        public var monetizationDetails: Google.YouTube.VideoMonetizationDetails?
        public var snippet: Google.YouTube.VideoSnippet?
        public var kind: String?
        @Named("projectDetails")
        public var projectDetails: JSON?
        @Named("brandPartner")
        public var brandPartner: Google.YouTube.BrandPartner?
        @Named("processingDetails")
        public var processingDetails: Google.YouTube.VideoProcessingDetails?
        @Named("paidProductPlacementDetails")
        public var paidProductPlacementDetails: Google.YouTube.VideoPaidProductPlacementDetails?
        @Named("ageGating")
        public var ageGating: Google.YouTube.VideoAgeGating?

        public init(
            statistics: Google.YouTube.VideoStatistics? = nil,
            status: Google.YouTube.VideoStatus? = nil,
            id: String? = nil,
            etag: String? = nil,
            recordingDetails: Google.YouTube.VideoRecordingDetails? = nil,
            player: Google.YouTube.VideoPlayer? = nil,
            liveStreamingDetails: Google.YouTube.VideoLiveStreamingDetails? = nil,
            suggestions: Google.YouTube.VideoSuggestions? = nil,
            topicDetails: Google.YouTube.VideoTopicDetails? = nil,
            contentDetails: Google.YouTube.VideoContentDetails? = nil,
            fileDetails: Google.YouTube.VideoFileDetails? = nil,
            localizations: [String: Google.YouTube.VideoLocalization]? = nil,
            monetizationDetails: Google.YouTube.VideoMonetizationDetails? = nil,
            snippet: Google.YouTube.VideoSnippet? = nil,
            kind: String? = nil,
            projectDetails: JSON? = nil,
            brandPartner: Google.YouTube.BrandPartner? = nil,
            processingDetails: Google.YouTube.VideoProcessingDetails? = nil,
            paidProductPlacementDetails: Google.YouTube.VideoPaidProductPlacementDetails? = nil,
            ageGating: Google.YouTube.VideoAgeGating? = nil
        ) {
            self.statistics = statistics
            self.status = status
            self.id = id
            self.etag = etag
            self.recordingDetails = recordingDetails
            self.player = player
            self.liveStreamingDetails = liveStreamingDetails
            self.suggestions = suggestions
            self.topicDetails = topicDetails
            self.contentDetails = contentDetails
            self.fileDetails = fileDetails
            self.localizations = localizations
            self.monetizationDetails = monetizationDetails
            self.snippet = snippet
            self.kind = kind
            self.projectDetails = projectDetails
            self.brandPartner = brandPartner
            self.processingDetails = processingDetails
            self.paidProductPlacementDetails = paidProductPlacementDetails
            self.ageGating = ageGating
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
        public var statistics: Google.YouTube.VideoStatistics?
        public var status: Google.YouTube.VideoStatus?
        public var id: String?
        public var etag: String?
        @Named("recordingDetails")
        public var recordingDetails: Google.YouTube.VideoRecordingDetails?
        public var player: Google.YouTube.VideoPlayer?
        @Named("liveStreamingDetails")
        public var liveStreamingDetails: Google.YouTube.VideoLiveStreamingDetails?
        public var suggestions: Google.YouTube.VideoSuggestions?
        @Named("topicDetails")
        public var topicDetails: Google.YouTube.VideoTopicDetails?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.VideoContentDetails?
        @Named("fileDetails")
        public var fileDetails: Google.YouTube.VideoFileDetails?
        public var localizations: [String: Google.YouTube.VideoLocalization]?
        @Named("monetizationDetails")
        public var monetizationDetails: Google.YouTube.VideoMonetizationDetails?
        public var snippet: Google.YouTube.VideoSnippet?
        public var kind: String?
        @Named("projectDetails")
        public var projectDetails: JSON?
        @Named("brandPartner")
        public var brandPartner: Google.YouTube.BrandPartner?
        @Named("processingDetails")
        public var processingDetails: Google.YouTube.VideoProcessingDetails?
        @Named("paidProductPlacementDetails")
        public var paidProductPlacementDetails: Google.YouTube.VideoPaidProductPlacementDetails?
        @Named("ageGating")
        public var ageGating: Google.YouTube.VideoAgeGating?

        public init(
            statistics: Google.YouTube.VideoStatistics? = nil,
            status: Google.YouTube.VideoStatus? = nil,
            id: String? = nil,
            etag: String? = nil,
            recordingDetails: Google.YouTube.VideoRecordingDetails? = nil,
            player: Google.YouTube.VideoPlayer? = nil,
            liveStreamingDetails: Google.YouTube.VideoLiveStreamingDetails? = nil,
            suggestions: Google.YouTube.VideoSuggestions? = nil,
            topicDetails: Google.YouTube.VideoTopicDetails? = nil,
            contentDetails: Google.YouTube.VideoContentDetails? = nil,
            fileDetails: Google.YouTube.VideoFileDetails? = nil,
            localizations: [String: Google.YouTube.VideoLocalization]? = nil,
            monetizationDetails: Google.YouTube.VideoMonetizationDetails? = nil,
            snippet: Google.YouTube.VideoSnippet? = nil,
            kind: String? = nil,
            projectDetails: JSON? = nil,
            brandPartner: Google.YouTube.BrandPartner? = nil,
            processingDetails: Google.YouTube.VideoProcessingDetails? = nil,
            paidProductPlacementDetails: Google.YouTube.VideoPaidProductPlacementDetails? = nil,
            ageGating: Google.YouTube.VideoAgeGating? = nil
        ) {
            self.statistics = statistics
            self.status = status
            self.id = id
            self.etag = etag
            self.recordingDetails = recordingDetails
            self.player = player
            self.liveStreamingDetails = liveStreamingDetails
            self.suggestions = suggestions
            self.topicDetails = topicDetails
            self.contentDetails = contentDetails
            self.fileDetails = fileDetails
            self.localizations = localizations
            self.monetizationDetails = monetizationDetails
            self.snippet = snippet
            self.kind = kind
            self.projectDetails = projectDetails
            self.brandPartner = brandPartner
            self.processingDetails = processingDetails
            self.paidProductPlacementDetails = paidProductPlacementDetails
            self.ageGating = ageGating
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
