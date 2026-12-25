import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoFileDetails: Hashable, Sendable, JSON.Coded {
        @Named("creationTime")
        public var creationTime: String?
        @Named("fileType")
        public var fileType: Google.YouTube.VideoFileDetails.FileType?
        @Named("fileSize")
        public var fileSize: String?
        @Named("durationMs")
        public var durationMs: String?
        @Named("audioStreams")
        public var audioStreams: [Google.YouTube.VideoFileDetailsAudioStream]?
        public var container: String?
        @Named("bitrateBps")
        public var bitrateBps: String?
        @Named("fileName")
        public var fileName: String?
        @Named("videoStreams")
        public var videoStreams: [Google.YouTube.VideoFileDetailsVideoStream]?

        public init(
            creationTime: String? = nil,
            fileType: Google.YouTube.VideoFileDetails.FileType? = nil,
            fileSize: String? = nil,
            durationMs: String? = nil,
            audioStreams: [Google.YouTube.VideoFileDetailsAudioStream]? = nil,
            container: String? = nil,
            bitrateBps: String? = nil,
            fileName: String? = nil,
            videoStreams: [Google.YouTube.VideoFileDetailsVideoStream]? = nil
        ) {
            self.creationTime = creationTime
            self.fileType = fileType
            self.fileSize = fileSize
            self.durationMs = durationMs
            self.audioStreams = audioStreams
            self.container = container
            self.bitrateBps = bitrateBps
            self.fileName = fileName
            self.videoStreams = videoStreams
        }
    }
}

extension Google.YouTube.VideoFileDetails {
    public enum FileType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case video
        case audio
        case image
        case archive
        case document
        case project
        case other
        case otherValue(String)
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
        public var rawValue: String {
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
}
