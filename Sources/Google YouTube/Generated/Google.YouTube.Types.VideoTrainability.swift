import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoTrainability: Hashable, Sendable, JSON.Coded {
        @Named("videoId")
        public var videoId: String?
        public var permitted: [String]?
        public var etag: String?
        public var kind: String?

        public init(videoId: String? = nil, permitted: [String]? = nil, etag: String? = nil, kind: String? = nil) {
            self.videoId = videoId
            self.permitted = permitted
            self.etag = etag
            self.kind = kind
        }
    }
}
