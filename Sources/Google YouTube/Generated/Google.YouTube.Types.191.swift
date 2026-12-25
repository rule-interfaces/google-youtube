import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityContentDetailsUpload: Hashable, Sendable, JSON.Coded {
        @Named("videoId")
        public var videoId: String?

        public init(videoId: String? = nil) {
            self.videoId = videoId
        }
    }
}
