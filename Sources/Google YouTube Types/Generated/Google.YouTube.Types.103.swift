import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoProcessingDetails: Hashable, Sendable, JSON.Coded {
        @Named("editorSuggestionsAvailability")
        public var editorSuggestionsAvailability: String?
        @Named("fileDetailsAvailability")
        public var fileDetailsAvailability: String?
        @Named("processingFailureReason")
        public var processingFailureReason: Google.YouTube.VideoProcessingDetails.ProcessingFailureReason?
        @Named("processingIssuesAvailability")
        public var processingIssuesAvailability: String?
        @Named("processingProgress")
        public var processingProgress: Google.YouTube.VideoProcessingDetailsProcessingProgress?
        @Named("processingStatus")
        public var processingStatus: Google.YouTube.VideoProcessingDetails.ProcessingStatus?
        @Named("tagSuggestionsAvailability")
        public var tagSuggestionsAvailability: String?
        @Named("thumbnailsAvailability")
        public var thumbnailsAvailability: String?

        public init(
            editorSuggestionsAvailability: String? = nil,
            fileDetailsAvailability: String? = nil,
            processingFailureReason: Google.YouTube.VideoProcessingDetails.ProcessingFailureReason? = nil,
            processingIssuesAvailability: String? = nil,
            processingProgress: Google.YouTube.VideoProcessingDetailsProcessingProgress? = nil,
            processingStatus: Google.YouTube.VideoProcessingDetails.ProcessingStatus? = nil,
            tagSuggestionsAvailability: String? = nil,
            thumbnailsAvailability: String? = nil
        ) {
            self.editorSuggestionsAvailability = editorSuggestionsAvailability
            self.fileDetailsAvailability = fileDetailsAvailability
            self.processingFailureReason = processingFailureReason
            self.processingIssuesAvailability = processingIssuesAvailability
            self.processingProgress = processingProgress
            self.processingStatus = processingStatus
            self.tagSuggestionsAvailability = tagSuggestionsAvailability
            self.thumbnailsAvailability = thumbnailsAvailability
        }
    }
}

extension Google.YouTube.VideoProcessingDetails.ProcessingFailureReason {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .uploadFailed: "uploadFailed"
        case .transcodeFailed: "transcodeFailed"
        case .streamingFailed: "streamingFailed"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Google.YouTube.VideoProcessingDetails.ProcessingStatus {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processing: "processing"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .terminated: "terminated"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.VideoProcessingDetails {
    public enum ProcessingFailureReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case uploadFailed
        case transcodeFailed
        case streamingFailed
        case other
        case otherValue(String)
    }
}

extension Google.YouTube.VideoProcessingDetails {
    public enum ProcessingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processing
        case succeeded
        case failed
        case terminated
        case other(String)
    }
}
