import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Video: Hashable, Sendable, JSON.Coded {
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
}
