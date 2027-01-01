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
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GoogleYouTubeContracts.API.Search.Request.ListQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.SearchListResponse
        }
    }
}

extension GoogleYouTubeContracts.API.Search: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/search"
        HTTP.Query.form(GoogleYouTubeContracts.API.Search.Request.ListQuery.self)
    }
}

extension GoogleYouTubeContracts.API.Search {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("channelId")
        public var channelId: String?
        @Named("channelType")
        public var channelType: GoogleYouTubeContracts.API.Search.Request.ListQuery.ChannelType?
        @Named("eventType")
        public var eventType: GoogleYouTubeContracts.API.Search.Request.ListQuery.EventType?
        @Named("forContentOwner")
        public var forContentOwner: Bool?
        @Named("forDeveloper")
        public var forDeveloper: Bool?
        @Named("forMine")
        public var forMine: Bool?
        public var location: String?
        @Named("locationRadius")
        public var locationRadius: String?
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var order: GoogleYouTubeContracts.API.Search.Request.ListQuery.Order?
        @Named("pageToken")
        public var pageToken: String?
        @Named("publishedAfter")
        public var publishedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("publishedBefore")
        public var publishedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var q: String?
        @Named("regionCode")
        public var regionCode: String?
        @Named("relevanceLanguage")
        public var relevanceLanguage: String?
        @Named("safeSearch")
        public var safeSearch: GoogleYouTubeContracts.API.Search.Request.ListQuery.SafeSearch?
        @Named("topicId")
        public var topicId: String?
        public var type: [String]?
        @Named("videoCaption")
        public var videoCaption: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoCaption?
        @Named("videoCategoryId")
        public var videoCategoryId: String?
        @Named("videoDefinition")
        public var videoDefinition: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoDefinition?
        @Named("videoDimension")
        public var videoDimension: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoDimension?
        @Named("videoDuration")
        public var videoDuration: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoDuration?
        @Named("videoEmbeddable")
        public var videoEmbeddable: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoEmbeddable?
        @Named("videoLicense")
        public var videoLicense: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoLicense?
        @Named("videoPaidProductPlacement")
        public var videoPaidProductPlacement: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoPaidProductPlacement?
        @Named("videoSyndicated")
        public var videoSyndicated: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoSyndicated?
        @Named("videoType")
        public var videoType: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoType?
        public var fields: String?

        public init(
            part: [String],
            channelId: String? = nil,
            channelType: GoogleYouTubeContracts.API.Search.Request.ListQuery.ChannelType? = nil,
            eventType: GoogleYouTubeContracts.API.Search.Request.ListQuery.EventType? = nil,
            forContentOwner: Bool? = nil,
            forDeveloper: Bool? = nil,
            forMine: Bool? = nil,
            location: String? = nil,
            locationRadius: String? = nil,
            maxResults: UInt32? = nil,
            onBehalfOfContentOwner: String? = nil,
            order: GoogleYouTubeContracts.API.Search.Request.ListQuery.Order? = nil,
            pageToken: String? = nil,
            publishedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            publishedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            q: String? = nil,
            regionCode: String? = nil,
            relevanceLanguage: String? = nil,
            safeSearch: GoogleYouTubeContracts.API.Search.Request.ListQuery.SafeSearch? = nil,
            topicId: String? = nil,
            type: [String]? = nil,
            videoCaption: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoCaption? = nil,
            videoCategoryId: String? = nil,
            videoDefinition: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoDefinition? = nil,
            videoDimension: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoDimension? = nil,
            videoDuration: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoDuration? = nil,
            videoEmbeddable: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoEmbeddable? = nil,
            videoLicense: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoLicense? = nil,
            videoPaidProductPlacement: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoPaidProductPlacement? = nil,
            videoSyndicated: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoSyndicated? = nil,
            videoType: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoType? = nil,
            fields: String? = nil
        ) {
            self.part = part
            self.channelId = channelId
            self.channelType = channelType
            self.eventType = eventType
            self.forContentOwner = forContentOwner
            self.forDeveloper = forDeveloper
            self.forMine = forMine
            self.location = location
            self.locationRadius = locationRadius
            self.maxResults = maxResults
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.order = order
            self.pageToken = pageToken
            self.publishedAfter = publishedAfter
            self.publishedBefore = publishedBefore
            self.q = q
            self.regionCode = regionCode
            self.relevanceLanguage = relevanceLanguage
            self.safeSearch = safeSearch
            self.topicId = topicId
            self.type = type
            self.videoCaption = videoCaption
            self.videoCategoryId = videoCategoryId
            self.videoDefinition = videoDefinition
            self.videoDimension = videoDimension
            self.videoDuration = videoDuration
            self.videoEmbeddable = videoEmbeddable
            self.videoLicense = videoLicense
            self.videoPaidProductPlacement = videoPaidProductPlacement
            self.videoSyndicated = videoSyndicated
            self.videoType = videoType
            self.fields = fields
        }
    }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery.ChannelType {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery.EventType {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery.SafeSearch {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoCaption {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoDefinition {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoDimension {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoDuration {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoEmbeddable {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoLicense {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoPaidProductPlacement {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoSyndicated {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoType {
    public var description: String { rawValue }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery {
    public enum ChannelType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case channelTypeUnspecified
        case any
        case show
    }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery {
    public enum EventType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case upcoming
        case live
        case completed
    }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case searchSortUnspecified
        case date
        case rating
        case viewCount
        case relevance
        case title
        case videoCount
    }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery {
    public enum SafeSearch: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case safeSearchSettingUnspecified
        case none
        case moderate
        case strict
    }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery {
    public enum VideoCaption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case videoCaptionUnspecified
        case any
        case closedCaption
        case none
    }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery {
    public enum VideoDefinition: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case standard
        case high
    }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery {
    public enum VideoDimension: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case _2D = "2d"
        case _3D = "3d"
    }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery {
    public enum VideoDuration: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case videoDurationUnspecified
        case any
        case short
        case medium
        case long
    }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery {
    public enum VideoEmbeddable: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case videoEmbeddableUnspecified
        case any
        case `true`
    }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery {
    public enum VideoLicense: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case youtube
        case creativeCommon
    }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery {
    public enum VideoPaidProductPlacement: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case videoPaidProductPlacementUnspecified
        case any
        case `true`
    }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery {
    public enum VideoSyndicated: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case videoSyndicatedUnspecified
        case any
        case `true`
    }
}

extension GoogleYouTubeContracts.API.Search.Request.ListQuery {
    public enum VideoType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case videoTypeUnspecified
        case any
        case movie
        case episode
    }
}
