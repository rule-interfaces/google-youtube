import Coder_Macros
public import Form
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleYouTubeContracts.API.Videos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resumable: Resumable.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: GoogleYouTubeContracts.API.Videos.Resumable.Request.CreateQuery,
                _ headers: GoogleYouTubeContracts.API.Videos.Resumable.Request.CreateHeaders,
                _ request: GoogleYouTubeContracts.API.Videos.Resumable.Request.Create
            ) async throws(Google.YouTube.Failure) -> HTTP.Reply.Message<GoogleYouTubeContracts.API.Videos.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension GoogleYouTubeContracts.API.Videos.Resumable: HTTP.Interface {}

extension GoogleYouTubeContracts.API.Videos.Resumable.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "resumable/upload/youtube/v3/videos"
        HTTP.Query.Pair("uploadType", "resumable")
        HTTP.Query.form(GoogleYouTubeContracts.API.Videos.Resumable.Request.CreateQuery.self)
        HTTP.Header.record(GoogleYouTubeContracts.API.Videos.Resumable.Request.CreateHeaders.self)
        HTTP.Body.json(GoogleYouTubeContracts.API.Videos.Resumable.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GoogleYouTubeContracts.API.Videos.Resumable.Reply.CreateHeaders>, HTTP.Reply.Nothing>, Google.YouTube.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GoogleYouTubeContracts.API.Videos.Resumable.Reply.CreateHeaders.self), HTTP.Reply.Nothing()), or: Google.YouTube.Failure.refusal)
    }
}

extension GoogleYouTubeContracts.API.Videos.Resumable {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.Videos.Resumable.Request {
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

extension GoogleYouTubeContracts.API.Videos.Resumable.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xUploadContentType: String?
        public var xUploadContentLength: Int64?

        public init(xUploadContentType: String? = nil, xUploadContentLength: Int64? = nil) {
            self.xUploadContentType = xUploadContentType
            self.xUploadContentLength = xUploadContentLength
        }
    }
}

extension GoogleYouTubeContracts.API.Videos.Resumable.Request {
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

extension GoogleYouTubeContracts.API.Videos.Resumable {
    public enum Reply {}
}

extension GoogleYouTubeContracts.API.Videos.Resumable.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var location: String

        public init(location: String) {
            self.location = location
        }
    }
}

extension GoogleYouTubeContracts.API.Videos.Resumable.Request.CreateHeaders {
    public static var names: [String] { ["X-Upload-Content-Type", "X-Upload-Content-Length"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xUploadContentType: values.xUploadContentType, xUploadContentLength: values.xUploadContentLength)
    }

    public var values: Values { .init(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleYouTubeContracts.API.Videos.Resumable.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Upload-Content-Type")
        public var xUploadContentType: String?
        @Named("X-Upload-Content-Length")
        public var xUploadContentLength: Int64?

        public init(xUploadContentType: String? = nil, xUploadContentLength: Int64? = nil) {
            self.xUploadContentType = xUploadContentType
            self.xUploadContentLength = xUploadContentLength
        }
    }
}

extension GoogleYouTubeContracts.API.Videos.Resumable.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleYouTubeContracts.API.Videos.Resumable.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String

        public init(location: String) {
            self.location = location
        }
    }
}
