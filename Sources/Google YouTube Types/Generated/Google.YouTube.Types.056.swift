import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveStream: Hashable, Sendable, JSON.Coded {
        public var cdn: Google.YouTube.CdnSettings?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.LiveStreamContentDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.LiveStreamSnippet?
        public var status: Google.YouTube.LiveStreamStatus?

        public init(
            cdn: Google.YouTube.CdnSettings? = nil,
            contentDetails: Google.YouTube.LiveStreamContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            snippet: Google.YouTube.LiveStreamSnippet? = nil,
            status: Google.YouTube.LiveStreamStatus? = nil
        ) {
            self.cdn = cdn
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.snippet = snippet
            self.status = status
        }
    }
}
