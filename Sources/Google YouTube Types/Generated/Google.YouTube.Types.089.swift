import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoTrainability: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var kind: String?
        public var permitted: [String]?
        @Named("videoId")
        public var videoId: String?

        public init(etag: String? = nil, kind: String? = nil, permitted: [String]? = nil, videoId: String? = nil) {
            self.etag = etag
            self.kind = kind
            self.permitted = permitted
            self.videoId = videoId
        }
    }
}
