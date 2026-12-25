import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Activity: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var kind: String?
        public var snippet: Google.YouTube.ActivitySnippet?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.ActivityContentDetails?
        public var id: String?

        public init(etag: String? = nil, kind: String? = nil, snippet: Google.YouTube.ActivitySnippet? = nil, contentDetails: Google.YouTube.ActivityContentDetails? = nil, id: String? = nil) {
            self.etag = etag
            self.kind = kind
            self.snippet = snippet
            self.contentDetails = contentDetails
            self.id = id
        }
    }
}
