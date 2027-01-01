public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoFileDetails: Hashable, Sendable, JSON.Coded {
        @Named("audioStreams")
        public var audioStreams: [Google.YouTube.VideoFileDetailsAudioStream]?
        @Named("bitrateBps")
        public var bitrateBps: Coder::Coder.Text<UInt64>?
        public var container: String?
        @Named("creationTime")
        public var creationTime: String?
        @Named("durationMs")
        public var durationMs: Coder::Coder.Text<UInt64>?
        @Named("fileName")
        public var fileName: String?
        @Named("fileSize")
        public var fileSize: Coder::Coder.Text<UInt64>?
        @Named("fileType")
        public var fileType: Google.YouTube.VideoFileDetails.FileType?
        @Named("videoStreams")
        public var videoStreams: [Google.YouTube.VideoFileDetailsVideoStream]?

        public init(
            audioStreams: [Google.YouTube.VideoFileDetailsAudioStream]? = nil,
            bitrateBps: Coder::Coder.Text<UInt64>? = nil,
            container: String? = nil,
            creationTime: String? = nil,
            durationMs: Coder::Coder.Text<UInt64>? = nil,
            fileName: String? = nil,
            fileSize: Coder::Coder.Text<UInt64>? = nil,
            fileType: Google.YouTube.VideoFileDetails.FileType? = nil,
            videoStreams: [Google.YouTube.VideoFileDetailsVideoStream]? = nil
        ) {
            self.audioStreams = audioStreams
            self.bitrateBps = bitrateBps
            self.container = container
            self.creationTime = creationTime
            self.durationMs = durationMs
            self.fileName = fileName
            self.fileSize = fileSize
            self.fileType = fileType
            self.videoStreams = videoStreams
        }
    }
}

extension Google.YouTube.VideoFileDetails.FileType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "video": .video
            case "audio": .audio
            case "image": .image
            case "archive": .archive
            case "document": .document
            case "project": .project
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .video: "video"
        case .audio: "audio"
        case .image: "image"
        case .archive: "archive"
        case .document: "document"
        case .project: "project"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Google.YouTube.VideoFileDetails {
    public enum FileType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case video
        case audio
        case image
        case archive
        case document
        case project
        case other
        case otherValue(String)
    }
}
