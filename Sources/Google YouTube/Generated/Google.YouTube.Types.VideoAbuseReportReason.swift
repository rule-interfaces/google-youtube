public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoAbuseReportReason: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var snippet: Google.YouTube.VideoAbuseReportReasonSnippet?
        public var etag: String?
        public var kind: String?

        public init(id: String? = nil, snippet: Google.YouTube.VideoAbuseReportReasonSnippet? = nil, etag: String? = nil, kind: String? = nil) {
            self.id = id
            self.snippet = snippet
            self.etag = etag
            self.kind = kind
        }
    }
}
