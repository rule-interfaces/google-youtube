import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatFanFundingEventDetails: Hashable, Sendable, JSON.Coded {
        @Named("amountMicros")
        public var amountMicros: String?
        @Named("amountDisplayString")
        public var amountDisplayString: String?
        @Named("userComment")
        public var userComment: String?
        public var currency: String?

        public init(amountMicros: String? = nil, amountDisplayString: String? = nil, userComment: String? = nil, currency: String? = nil) {
            self.amountMicros = amountMicros
            self.amountDisplayString = amountDisplayString
            self.userComment = userComment
            self.currency = currency
        }
    }
}
