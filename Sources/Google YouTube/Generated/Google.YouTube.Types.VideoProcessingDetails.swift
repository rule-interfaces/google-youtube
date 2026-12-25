import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoProcessingDetails: Hashable, Sendable, JSON.Coded {
        @Named("processingFailureReason")
        public var processingFailureReason: Google.YouTube.VideoProcessingDetails.ProcessingFailureReason?
        @Named("processingStatus")
        public var processingStatus: Google.YouTube.VideoProcessingDetails.ProcessingStatus?
        @Named("tagSuggestionsAvailability")
        public var tagSuggestionsAvailability: String?
        @Named("editorSuggestionsAvailability")
        public var editorSuggestionsAvailability: String?
        @Named("thumbnailsAvailability")
        public var thumbnailsAvailability: String?
        @Named("fileDetailsAvailability")
        public var fileDetailsAvailability: String?
        @Named("processingProgress")
        public var processingProgress: Google.YouTube.VideoProcessingDetailsProcessingProgress?
        @Named("processingIssuesAvailability")
        public var processingIssuesAvailability: String?

        public init(
            processingFailureReason: Google.YouTube.VideoProcessingDetails.ProcessingFailureReason? = nil,
            processingStatus: Google.YouTube.VideoProcessingDetails.ProcessingStatus? = nil,
            tagSuggestionsAvailability: String? = nil,
            editorSuggestionsAvailability: String? = nil,
            thumbnailsAvailability: String? = nil,
            fileDetailsAvailability: String? = nil,
            processingProgress: Google.YouTube.VideoProcessingDetailsProcessingProgress? = nil,
            processingIssuesAvailability: String? = nil
        ) {
            self.processingFailureReason = processingFailureReason
            self.processingStatus = processingStatus
            self.tagSuggestionsAvailability = tagSuggestionsAvailability
            self.editorSuggestionsAvailability = editorSuggestionsAvailability
            self.thumbnailsAvailability = thumbnailsAvailability
            self.fileDetailsAvailability = fileDetailsAvailability
            self.processingProgress = processingProgress
            self.processingIssuesAvailability = processingIssuesAvailability
        }
    }
}

extension Google.YouTube.VideoProcessingDetails {
    public enum ProcessingFailureReason: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case uploadFailed
        case transcodeFailed
        case streamingFailed
        case other
        case otherValue(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "uploadFailed": .uploadFailed
                case "transcodeFailed": .transcodeFailed
                case "streamingFailed": .streamingFailed
                case "other": .other
                default: .otherValue(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .uploadFailed: "uploadFailed"
            case .transcodeFailed: "transcodeFailed"
            case .streamingFailed: "streamingFailed"
            case .other: "other"
            case .otherValue(let value): value
            }
        }
    }
}

extension Google.YouTube.VideoProcessingDetails {
    public enum ProcessingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case processing
        case succeeded
        case failed
        case terminated
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "processing": .processing
                case "succeeded": .succeeded
                case "failed": .failed
                case "terminated": .terminated
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .processing: "processing"
            case .succeeded: "succeeded"
            case .failed: "failed"
            case .terminated: "terminated"
            case .other(let value): value
            }
        }
    }
}
