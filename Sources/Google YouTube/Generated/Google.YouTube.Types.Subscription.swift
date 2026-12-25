import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscription: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var snippet: Google.YouTube.SubscriptionSnippet?
        @Named("subscriberSnippet")
        public var subscriberSnippet: Google.YouTube.SubscriptionSubscriberSnippet?
        @Named("contentDetails")
        public var contentDetails: Google.YouTube.SubscriptionContentDetails?
        public var kind: String?
        public var etag: String?

        public init(
            id: String? = nil,
            snippet: Google.YouTube.SubscriptionSnippet? = nil,
            subscriberSnippet: Google.YouTube.SubscriptionSubscriberSnippet? = nil,
            contentDetails: Google.YouTube.SubscriptionContentDetails? = nil,
            kind: String? = nil,
            etag: String? = nil
        ) {
            self.id = id
            self.snippet = snippet
            self.subscriberSnippet = subscriberSnippet
            self.contentDetails = contentDetails
            self.kind = kind
            self.etag = etag
        }
    }
}
