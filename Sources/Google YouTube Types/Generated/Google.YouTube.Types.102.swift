import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscription: Hashable, Sendable, JSON.Coded {
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.SubscriptionContentDetails?
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var snippet: Google.YouTube.SubscriptionSnippet?
        @Named("subscriberSnippet")
        public var subscriberSnippet: Google.YouTube.SubscriptionSubscriberSnippet?

        @inline(never)
        public init(
            contentDetails: Google.YouTube.SubscriptionContentDetails? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            snippet: Google.YouTube.SubscriptionSnippet? = nil,
            subscriberSnippet: Google.YouTube.SubscriptionSubscriberSnippet? = nil
        ) {
            self.contentDetails = contentDetails
            self.etag = etag
            self.id = id
            self.kind = kind
            self.snippet = snippet
            self.subscriberSnippet = subscriberSnippet
        }
    }
}
