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
        @Named("videoDuration")
        public var videoDuration: Google.YouTube.API.Search.Request.GetQuery.VideoDuration?
        @Named("videoType")
        public var videoType: Google.YouTube.API.Search.Request.GetQuery.VideoType?
        @Named("videoCategoryId")
        public var videoCategoryId: String?
        @Named("publishedBefore")
        public var publishedBefore: String?
        public var type: [String]?
        @Named("videoEmbeddable")
        public var videoEmbeddable: Google.YouTube.API.Search.Request.GetQuery.VideoEmbeddable?
        @Named("relevanceLanguage")
        public var relevanceLanguage: String?
        @Named("regionCode")
        public var regionCode: String?
        @Named("videoDimension")
        public var videoDimension: Google.YouTube.API.Search.Request.GetQuery.VideoDimension?
        public var q: String?
        public var location: String?
        @Named("forContentOwner")
        public var forContentOwner: Bool?
        @Named("locationRadius")
        public var locationRadius: String?
        @Named("videoDefinition")
        public var videoDefinition: Google.YouTube.API.Search.Request.GetQuery.VideoDefinition?
        public var order: Google.YouTube.API.Search.Request.GetQuery.Order?
        @Named("publishedAfter")
        public var publishedAfter: String?
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?
        @Named("channelType")
        public var channelType: Google.YouTube.API.Search.Request.GetQuery.ChannelType?
        @Named("videoLicense")
        public var videoLicense: Google.YouTube.API.Search.Request.GetQuery.VideoLicense?
        @Named("videoSyndicated")
        public var videoSyndicated: Google.YouTube.API.Search.Request.GetQuery.VideoSyndicated?
        @Named("maxResults")
        public var maxResults: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("eventType")
        public var eventType: Google.YouTube.API.Search.Request.GetQuery.EventType?
        @Named("safeSearch")
        public var safeSearch: Google.YouTube.API.Search.Request.GetQuery.SafeSearch?
        @Named("topicId")
        public var topicId: String?
        @Named("videoPaidProductPlacement")
        public var videoPaidProductPlacement: Google.YouTube.API.Search.Request.GetQuery.VideoPaidProductPlacement?
        @Named("forDeveloper")
        public var forDeveloper: Bool?
        @Named("forMine")
        public var forMine: Bool?
        @Named("channelId")
        public var channelId: String?
        @Named("videoCaption")
        public var videoCaption: Google.YouTube.API.Search.Request.GetQuery.VideoCaption?

        public init(
            part: [String],
            videoDuration: Google.YouTube.API.Search.Request.GetQuery.VideoDuration? = nil,
            videoType: Google.YouTube.API.Search.Request.GetQuery.VideoType? = nil,
            videoCategoryId: String? = nil,
            publishedBefore: String? = nil,
            type: [String]? = nil,
            videoEmbeddable: Google.YouTube.API.Search.Request.GetQuery.VideoEmbeddable? = nil,
            relevanceLanguage: String? = nil,
            regionCode: String? = nil,
            videoDimension: Google.YouTube.API.Search.Request.GetQuery.VideoDimension? = nil,
            q: String? = nil,
            location: String? = nil,
            forContentOwner: Bool? = nil,
            locationRadius: String? = nil,
            videoDefinition: Google.YouTube.API.Search.Request.GetQuery.VideoDefinition? = nil,
            order: Google.YouTube.API.Search.Request.GetQuery.Order? = nil,
            publishedAfter: String? = nil,
            onBehalfOfContentOwner: String? = nil,
            channelType: Google.YouTube.API.Search.Request.GetQuery.ChannelType? = nil,
            videoLicense: Google.YouTube.API.Search.Request.GetQuery.VideoLicense? = nil,
            videoSyndicated: Google.YouTube.API.Search.Request.GetQuery.VideoSyndicated? = nil,
            maxResults: Int64? = nil,
            pageToken: String? = nil,
            eventType: Google.YouTube.API.Search.Request.GetQuery.EventType? = nil,
            safeSearch: Google.YouTube.API.Search.Request.GetQuery.SafeSearch? = nil,
            topicId: String? = nil,
            videoPaidProductPlacement: Google.YouTube.API.Search.Request.GetQuery.VideoPaidProductPlacement? = nil,
            forDeveloper: Bool? = nil,
            forMine: Bool? = nil,
            channelId: String? = nil,
            videoCaption: Google.YouTube.API.Search.Request.GetQuery.VideoCaption? = nil
        ) {
            self.part = part
            self.videoDuration = videoDuration
            self.videoType = videoType
            self.videoCategoryId = videoCategoryId
            self.publishedBefore = publishedBefore
            self.type = type
            self.videoEmbeddable = videoEmbeddable
            self.relevanceLanguage = relevanceLanguage
            self.regionCode = regionCode
            self.videoDimension = videoDimension
            self.q = q
            self.location = location
            self.forContentOwner = forContentOwner
            self.locationRadius = locationRadius
            self.videoDefinition = videoDefinition
            self.order = order
            self.publishedAfter = publishedAfter
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
            self.channelType = channelType
            self.videoLicense = videoLicense
            self.videoSyndicated = videoSyndicated
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.eventType = eventType
            self.safeSearch = safeSearch
            self.topicId = topicId
            self.videoPaidProductPlacement = videoPaidProductPlacement
            self.forDeveloper = forDeveloper
            self.forMine = forMine
            self.channelId = channelId
            self.videoCaption = videoCaption
        }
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
    public enum VideoType: String, Hashable, Sendable, Form.Coded {
        case videoTypeUnspecified
        case any
        case movie
        case episode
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
    public enum VideoDimension: String, Hashable, Sendable, Form.Coded {
        case any
        case _2D = "2d"
        case _3D = "3d"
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
    public enum ChannelType: String, Hashable, Sendable, Form.Coded {
        case channelTypeUnspecified
        case any
        case show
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
    public enum VideoSyndicated: String, Hashable, Sendable, Form.Coded {
        case videoSyndicatedUnspecified
        case any
        case `true`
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
    public enum SafeSearch: String, Hashable, Sendable, Form.Coded {
        case safeSearchSettingUnspecified
        case none
        case moderate
        case strict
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
    public enum VideoCaption: String, Hashable, Sendable, Form.Coded {
        case videoCaptionUnspecified
        case any
        case closedCaption
        case none
    }
}
