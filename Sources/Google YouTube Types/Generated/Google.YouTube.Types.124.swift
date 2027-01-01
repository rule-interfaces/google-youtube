import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Activity: Hashable, Sendable, JSON.Coded {
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.ActivityContentDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.ActivitySnippet?

        @inline(never)
        public init(contentDetails: Google.YouTube.ActivityContentDetails? = nil, etag: String? = nil, id: String? = nil, kind: String? = nil, snippet: Google.YouTube.ActivitySnippet? = nil) {
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.snippet = snippet
        }
    }
}
