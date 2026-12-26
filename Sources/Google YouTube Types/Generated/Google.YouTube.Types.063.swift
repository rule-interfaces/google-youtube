public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistItemContentDetails: Hashable, Sendable, JSON.Coded {
        @Named("endAt")
        public var endAt: String?
        public var note: String?
        @Named("startAt")
        public var startAt: String?
        @Named("videoId")
        public var videoId: String?
        @Named("videoPublishedAt")
        public var videoPublishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(endAt: String? = nil, note: String? = nil, startAt: String? = nil, videoId: String? = nil, videoPublishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.endAt = endAt
            self.note = note
            self.startAt = startAt
            self.videoId = videoId
            self.videoPublishedAt = videoPublishedAt
        }
    }
}
