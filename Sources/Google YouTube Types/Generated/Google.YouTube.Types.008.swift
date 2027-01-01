import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Video: Hashable, Sendable, JSON.Coded {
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
