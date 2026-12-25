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
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.Search.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.SearchListResponse
        }
    }
}

extension Google.YouTube.API.Search: HTTP.Interface {}

extension Google.YouTube.API.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/search"
        HTTP.Query.form(Google.YouTube.API.Search.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.Search {
    public enum Request {}
}

extension Google.YouTube.API.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        @Named("channelId")
        public var channelId: String?
        @Named("channelType")
        public var channelType: Google.YouTube.API.Search.Request.GetQuery.ChannelType?
        @Named("eventType")
        public var eventType: Google.YouTube.API.Search.Request.GetQuery.EventType?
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
        public var maxResults: Int64?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        public var order: Google.YouTube.API.Search.Request.GetQuery.Order?
        @Named("pageToken")
        public var pageToken: String?
        @Named("publishedAfter")
        public var publishedAfter: String?
        @Named("publishedBefore")
        public var publishedBefore: String?
        public var q: String?
        @Named("regionCode")
        public var regionCode: String?
        @Named("relevanceLanguage")
        public var relevanceLanguage: String?
        @Named("safeSearch")
        public var safeSearch: Google.YouTube.API.Search.Request.GetQuery.SafeSearch?
        @Named("topicId")
        public var topicId: String?
        public var type: [String]?
        @Named("videoCaption")
        public var videoCaption: Google.YouTube.API.Search.Request.GetQuery.VideoCaption?
        @Named("videoCategoryId")
        public var videoCategoryId: String?
        @Named("videoDefinition")
        public var videoDefinition: Google.YouTube.API.Search.Request.GetQuery.VideoDefinition?
        @Named("videoDimension")
        public var videoDimension: Google.YouTube.API.Search.Request.GetQuery.VideoDimension?
        @Named("videoDuration")
        public var videoDuration: Google.YouTube.API.Search.Request.GetQuery.VideoDuration?
        @Named("videoEmbeddable")
        public var videoEmbeddable: Google.YouTube.API.Search.Request.GetQuery.VideoEmbeddable?
        @Named("videoLicense")
        public var videoLicense: Google.YouTube.API.Search.Request.GetQuery.VideoLicense?
        @Named("videoPaidProductPlacement")
        public var videoPaidProductPlacement: Google.YouTube.API.Search.Request.GetQuery.VideoPaidProductPlacement?
        @Named("videoSyndicated")
        public var videoSyndicated: Google.YouTube.API.Search.Request.GetQuery.VideoSyndicated?
        @Named("videoType")
        public var videoType: Google.YouTube.API.Search.Request.GetQuery.VideoType?

        public init(
            part: [String],
            channelId: String? = nil,
            channelType: Google.YouTube.API.Search.Request.GetQuery.ChannelType? = nil,
            eventType: Google.YouTube.API.Search.Request.GetQuery.EventType? = nil,
            forContentOwner: Bool? = nil,
            forDeveloper: Bool? = nil,
            forMine: Bool? = nil,
            location: String? = nil,
            locationRadius: String? = nil,
            maxResults: Int64? = nil,
            onBehalfOfContentOwner: String? = nil,
            order: Google.YouTube.API.Search.Request.GetQuery.Order? = nil,
            pageToken: String? = nil,
            publishedAfter: String? = nil,
            publishedBefore: String? = nil,
            q: String? = nil,
            regionCode: String? = nil,
            relevanceLanguage: String? = nil,
            safeSearch: Google.YouTube.API.Search.Request.GetQuery.SafeSearch? = nil,
            topicId: String? = nil,
            type: [String]? = nil,
            videoCaption: Google.YouTube.API.Search.Request.GetQuery.VideoCaption? = nil,
            videoCategoryId: String? = nil,
            videoDefinition: Google.YouTube.API.Search.Request.GetQuery.VideoDefinition? = nil,
            videoDimension: Google.YouTube.API.Search.Request.GetQuery.VideoDimension? = nil,
            videoDuration: Google.YouTube.API.Search.Request.GetQuery.VideoDuration? = nil,
            videoEmbeddable: Google.YouTube.API.Search.Request.GetQuery.VideoEmbeddable? = nil,
            videoLicense: Google.YouTube.API.Search.Request.GetQuery.VideoLicense? = nil,
            videoPaidProductPlacement: Google.YouTube.API.Search.Request.GetQuery.VideoPaidProductPlacement? = nil,
            videoSyndicated: Google.YouTube.API.Search.Request.GetQuery.VideoSyndicated? = nil,
            videoType: Google.YouTube.API.Search.Request.GetQuery.VideoType? = nil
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
        }
    }
}

extension Google.YouTube.API.Search.Request.GetQuery {
    public enum ChannelType: String, Hashable, Sendable, Form.Coded {
        case channelTypeUnspecified
        case any
        case show
    }
}

extension Google.YouTube.API.Search.Request.GetQuery {
    public enum EventType: String, Hashable, Sendable, Form.Coded {
        case none
        case upcoming
        case live
        case completed
    }
}

extension Google.YouTube.API.Search.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case searchSortUnspecified
        case date
        case rating
        case viewCount
        case relevance
        case title
        case videoCount
    }
}

extension Google.YouTube.API.Search.Request.GetQuery {
    public enum SafeSearch: String, Hashable, Sendable, Form.Coded {
        case safeSearchSettingUnspecified
        case none
        case moderate
        case strict
    }
}

extension Google.YouTube.API.Search.Request.GetQuery {
    public enum VideoCaption: String, Hashable, Sendable, Form.Coded {
        case videoCaptionUnspecified
        case any
        case closedCaption
        case none
    }
}

extension Google.YouTube.API.Search.Request.GetQuery {
    public enum VideoDefinition: String, Hashable, Sendable, Form.Coded {
        case any
        case standard
        case high
    }
}

extension Google.YouTube.API.Search.Request.GetQuery {
    public enum VideoDimension: String, Hashable, Sendable, Form.Coded {
        case any
        case _2D = "2d"
        case _3D = "3d"
    }
}

extension Google.YouTube.API.Search.Request.GetQuery {
    public enum VideoDuration: String, Hashable, Sendable, Form.Coded {
        case videoDurationUnspecified
        case any
        case short
        case medium
        case long
    }
}

extension Google.YouTube.API.Search.Request.GetQuery {
    public enum VideoEmbeddable: String, Hashable, Sendable, Form.Coded {
        case videoEmbeddableUnspecified
        case any
        case `true`
    }
}

extension Google.YouTube.API.Search.Request.GetQuery {
    public enum VideoLicense: String, Hashable, Sendable, Form.Coded {
        case any
        case youtube
        case creativeCommon
    }
}

extension Google.YouTube.API.Search.Request.GetQuery {
    public enum VideoPaidProductPlacement: String, Hashable, Sendable, Form.Coded {
        case videoPaidProductPlacementUnspecified
        case any
        case `true`
    }
}

extension Google.YouTube.API.Search.Request.GetQuery {
    public enum VideoSyndicated: String, Hashable, Sendable, Form.Coded {
        case videoSyndicatedUnspecified
        case any
        case `true`
    }
}

extension Google.YouTube.API.Search.Request.GetQuery {
    public enum VideoType: String, Hashable, Sendable, Form.Coded {
        case videoTypeUnspecified
        case any
        case movie
        case episode
    }
}
