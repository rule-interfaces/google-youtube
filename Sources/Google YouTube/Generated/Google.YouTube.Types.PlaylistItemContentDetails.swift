import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistItemContentDetails: Hashable, Sendable, JSON.Coded {
        @Named("endAt")
        public var endAt: String?
        public var note: String?
        @Named("videoId")
        public var videoId: String?
        @Named("videoPublishedAt")
        public var videoPublishedAt: String?
        @Named("startAt")
        public var startAt: String?

        public init(endAt: String? = nil, note: String? = nil, videoId: String? = nil, videoPublishedAt: String? = nil, startAt: String? = nil) {
            self.endAt = endAt
            self.note = note
            self.videoId = videoId
            self.videoPublishedAt = videoPublishedAt
            self.startAt = startAt
        }
    }
}
