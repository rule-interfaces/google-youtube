public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoAbuseReportReason: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.VideoAbuseReportReasonSnippet?

        public init(etag: String? = nil, id: String? = nil, kind: String? = nil, snippet: Google.YouTube.VideoAbuseReportReasonSnippet? = nil) {
            self.etag = etag
            self.id = id
            self.kind = kind
            self.snippet = snippet
        }
    }
}
