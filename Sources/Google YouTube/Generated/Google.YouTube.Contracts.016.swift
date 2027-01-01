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
    public struct Videos: Videos.Interface, Sendable {
        public protocol Interface {
            var upload: GoogleYouTubeContracts.API.Videos.Upload { get }
            var getRating: GoogleYouTubeContracts.API.Videos.GetRating { get }
            var resumable: GoogleYouTubeContracts.API.Videos.Resumable { get }
            var rate: GoogleYouTubeContracts.API.Videos.Rate { get }
            var reportAbuse: GoogleYouTubeContracts.API.Videos.ReportAbuse { get }
            func batchGetStats(_ query: GoogleYouTubeContracts.API.Videos.Request.BatchGetStatsQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.BatchGetStatsResponse
            func list(_ query: GoogleYouTubeContracts.API.Videos.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoListResponse
            func create(
                _ query: GoogleYouTubeContracts.API.Videos.Request.CreateQuery,
                _ request: GoogleYouTubeContracts.API.Videos.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.Video
            func replace(
                _ query: GoogleYouTubeContracts.API.Videos.Request.ReplaceQuery,
                _ request: GoogleYouTubeContracts.API.Videos.Request.Replace
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.Video
            func delete(_ query: GoogleYouTubeContracts.API.Videos.Request.DeleteQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension GoogleYouTubeContracts.API.Videos: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Videos.BatchGetStats: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/videos:batchGetStats"
        HTTP.Query.form(GoogleYouTubeContracts.API.Videos.Request.BatchGetStatsQuery.self)
    }
}

extension GoogleYouTubeContracts.API.Videos.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/videos"
        HTTP.Query.form(GoogleYouTubeContracts.API.Videos.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.Videos.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/videos"
        HTTP.Query.form(GoogleYouTubeContracts.API.Videos.Request.CreateQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.Videos.Request.Create.self)
    }
}

extension GoogleYouTubeContracts.API.Videos.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "youtube/v3/videos"
        HTTP.Query.form(GoogleYouTubeContracts.API.Videos.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.Videos.Request.Replace.self)
    }
}

extension GoogleYouTubeContracts.API.Videos.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "youtube/v3/videos"
        HTTP.Query.form(GoogleYouTubeContracts.API.Videos.Request.DeleteQuery.self)
    }
}

extension GoogleYouTubeContracts.API.Videos {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Videos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchGetStatsQuery: Hashable, Sendable, Form.Coded {
        public var id: [String]?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var part: [String]?
        public var fields: String?

        public init(id: [String]? = nil, onBehalfOfContentOwner: String? = nil, part: [String]? = nil, fields: String? = nil) {
            self.id = id
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.part = part
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.Videos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        public var chart: GoogleYouTubeContracts.API.Videos.Request.ListQuery.Chart?
        public var hl: String?
        public var id: [String]?
        public var locale: String?
        @Named("maxHeight")
        public var maxHeight: Int32?
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("maxWidth")
        public var maxWidth: Int32?
        @Named("myRating")
        public var myRating: GoogleYouTubeContracts.API.Videos.Request.ListQuery.MyRating?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("pageToken")
        public var pageToken: String?
        @Named("regionCode")
        public var regionCode: String?
        @Named("videoCategoryId")
        public var videoCategoryId: String?
        public var fields: String?

        public init(
            part: [String],
            chart: GoogleYouTubeContracts.API.Videos.Request.ListQuery.Chart? = nil,
            hl: String? = nil,
            id: [String]? = nil,
            locale: String? = nil,
            maxHeight: Int32? = nil,
            maxResults: UInt32? = nil,
            maxWidth: Int32? = nil,
            myRating: GoogleYouTubeContracts.API.Videos.Request.ListQuery.MyRating? = nil,
            onBehalfOfContentOwner: String? = nil,
            pageToken: String? = nil,
            regionCode: String? = nil,
            videoCategoryId: String? = nil,
            fields: String? = nil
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
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.Videos.Request {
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
        public var fields: String?

        public init(
            part: [String],
            autoLevels: Bool? = nil,
            notifySubscribers: Bool? = nil,
            onBehalfOfContentOwner: String? = nil,
            onBehalfOfContentOwnerChannel: String? = nil,
            stabilize: Bool? = nil,
            fields: String? = nil
        ) {
            self.part = part
            self.autoLevels = autoLevels
            self.notifySubscribers = notifySubscribers
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.onBehalfOfContentOwnerChannel = onBehalfOfContentOwnerChannel
            self.stabilize = stabilize
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.Videos.Request {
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

        @inline(never)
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

extension GoogleYouTubeContracts.API.Videos.Request {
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

extension GoogleYouTubeContracts.API.Videos.Request {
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

        @inline(never)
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

extension GoogleYouTubeContracts.API.Videos.Request {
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

extension GoogleYouTubeContracts.API.Videos.Request.ListQuery.Chart {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.Videos.Request.ListQuery.MyRating {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.Videos.Request.ListQuery {
    public enum Chart: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chartUnspecified
        case mostPopular
    }
}

extension GoogleYouTubeContracts.API.Videos.Request.ListQuery {
    public enum MyRating: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case like
        case dislike
    }
}
