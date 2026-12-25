import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveStream: Hashable, Sendable, JSON.Coded {
        public var snippet: Google.YouTube.LiveStreamSnippet?
        public var kind: String?
        public var cdn: Google.YouTube.CdnSettings?
        public var id: String?
        public var etag: String?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.LiveStreamContentDetails?
        public var status: Google.YouTube.LiveStreamStatus?

        public init(
            snippet: Google.YouTube.LiveStreamSnippet? = nil,
            kind: String? = nil,
            cdn: Google.YouTube.CdnSettings? = nil,
            id: String? = nil,
            etag: String? = nil,
            contentDetails: Google.YouTube.LiveStreamContentDetails? = nil,
            status: Google.YouTube.LiveStreamStatus? = nil
        ) {
            self.snippet = snippet
            self.kind = kind
            self.cdn = cdn
            self.id = id
            self.etag = etag
            self.contentDetails = contentDetails
            self.status = status
        }
    }
}
