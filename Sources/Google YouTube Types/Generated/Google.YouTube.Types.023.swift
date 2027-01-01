import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoSuggestions: Hashable, Sendable, JSON.Coded {
        @Named("editorSuggestions")
        public var editorSuggestions: [Google.YouTube.VideoSuggestions.EditorSuggestions]?
        @Named("processingErrors")
        public var processingErrors: [Google.YouTube.VideoSuggestions.ProcessingErrors]?
        @Named("processingHints")
        public var processingHints: [Google.YouTube.VideoSuggestions.ProcessingHints]?
        @Named("processingWarnings")
        public var processingWarnings: [Google.YouTube.VideoSuggestions.ProcessingWarnings]?
        @Named("tagSuggestions")
        public var tagSuggestions: [Google.YouTube.VideoSuggestionsTagSuggestion]?

        public init(
            editorSuggestions: [Google.YouTube.VideoSuggestions.EditorSuggestions]? = nil,
            processingErrors: [Google.YouTube.VideoSuggestions.ProcessingErrors]? = nil,
            processingHints: [Google.YouTube.VideoSuggestions.ProcessingHints]? = nil,
            processingWarnings: [Google.YouTube.VideoSuggestions.ProcessingWarnings]? = nil,
            tagSuggestions: [Google.YouTube.VideoSuggestionsTagSuggestion]? = nil
        ) {
            self.editorSuggestions = editorSuggestions
            self.processingErrors = processingErrors
            self.processingHints = processingHints
            self.processingWarnings = processingWarnings
            self.tagSuggestions = tagSuggestions
        }
    }
}

extension Google.YouTube.VideoSuggestions.EditorSuggestions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "videoAutoLevels": .videoAutoLevels
            case "videoStabilize": .videoStabilize
            case "videoCrop": .videoCrop
            case "audioQuietAudioSwap": .audioQuietAudioSwap
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .videoAutoLevels: "videoAutoLevels"
        case .videoStabilize: "videoStabilize"
        case .videoCrop: "videoCrop"
        case .audioQuietAudioSwap: "audioQuietAudioSwap"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.VideoSuggestions.ProcessingErrors {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "audioFile": .audioFile
            case "imageFile": .imageFile
            case "projectFile": .projectFile
            case "notAVideoFile": .notAVideoFile
            case "docFile": .docFile
            case "archiveFile": .archiveFile
            case "unsupportedSpatialAudioLayout": .unsupportedSpatialAudioLayout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audioFile: "audioFile"
        case .imageFile: "imageFile"
        case .projectFile: "projectFile"
        case .notAVideoFile: "notAVideoFile"
        case .docFile: "docFile"
        case .archiveFile: "archiveFile"
        case .unsupportedSpatialAudioLayout: "unsupportedSpatialAudioLayout"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.VideoSuggestions.ProcessingHints {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "nonStreamableMov": .nonStreamableMov
            case "sendBestQualityVideo": .sendBestQualityVideo
            case "sphericalVideo": .sphericalVideo
            case "spatialAudio": .spatialAudio
            case "vrVideo": .vrVideo
            case "hdrVideo": .hdrVideo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nonStreamableMov: "nonStreamableMov"
        case .sendBestQualityVideo: "sendBestQualityVideo"
        case .sphericalVideo: "sphericalVideo"
        case .spatialAudio: "spatialAudio"
        case .vrVideo: "vrVideo"
        case .hdrVideo: "hdrVideo"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.VideoSuggestions.ProcessingWarnings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknownContainer": .unknownContainer
            case "unknownVideoCodec": .unknownVideoCodec
            case "unknownAudioCodec": .unknownAudioCodec
            case "inconsistentResolution": .inconsistentResolution
            case "hasEditlist": .hasEditlist
            case "problematicVideoCodec": .problematicVideoCodec
            case "problematicAudioCodec": .problematicAudioCodec
            case "unsupportedVrStereoMode": .unsupportedVrStereoMode
            case "unsupportedSphericalProjectionType": .unsupportedSphericalProjectionType
            case "unsupportedHdrPixelFormat": .unsupportedHdrPixelFormat
            case "unsupportedHdrColorMetadata": .unsupportedHdrColorMetadata
            case "problematicHdrLookupTable": .problematicHdrLookupTable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknownContainer: "unknownContainer"
        case .unknownVideoCodec: "unknownVideoCodec"
        case .unknownAudioCodec: "unknownAudioCodec"
        case .inconsistentResolution: "inconsistentResolution"
        case .hasEditlist: "hasEditlist"
        case .problematicVideoCodec: "problematicVideoCodec"
        case .problematicAudioCodec: "problematicAudioCodec"
        case .unsupportedVrStereoMode: "unsupportedVrStereoMode"
        case .unsupportedSphericalProjectionType: "unsupportedSphericalProjectionType"
        case .unsupportedHdrPixelFormat: "unsupportedHdrPixelFormat"
        case .unsupportedHdrColorMetadata: "unsupportedHdrColorMetadata"
        case .problematicHdrLookupTable: "problematicHdrLookupTable"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.VideoSuggestions {
    public enum EditorSuggestions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case videoAutoLevels
        case videoStabilize
        case videoCrop
        case audioQuietAudioSwap
        case other(String)
    }
}

extension Google.YouTube.VideoSuggestions {
    public enum ProcessingErrors: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audioFile
        case imageFile
        case projectFile
        case notAVideoFile
        case docFile
        case archiveFile
        case unsupportedSpatialAudioLayout
        case other(String)
    }
}

extension Google.YouTube.VideoSuggestions {
    public enum ProcessingHints: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nonStreamableMov
        case sendBestQualityVideo
        case sphericalVideo
        case spatialAudio
        case vrVideo
        case hdrVideo
        case other(String)
    }
}

extension Google.YouTube.VideoSuggestions {
    public enum ProcessingWarnings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknownContainer
        case unknownVideoCodec
        case unknownAudioCodec
        case inconsistentResolution
        case hasEditlist
        case problematicVideoCodec
        case problematicAudioCodec
        case unsupportedVrStereoMode
        case unsupportedSphericalProjectionType
        case unsupportedHdrPixelFormat
        case unsupportedHdrColorMetadata
        case problematicHdrLookupTable
        case other(String)
    }
}
