import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatSuperChatDetails: Hashable, Sendable, JSON.Coded {
        @Named("amountDisplayString")
        public var amountDisplayString: String?
        @Named("amountMicros")
        public var amountMicros: String?
        public var currency: String?
        public var tier: Int64?
        @Named("userComment")
        public var userComment: String?

        public init(amountDisplayString: String? = nil, amountMicros: String? = nil, currency: String? = nil, tier: Int64? = nil, userComment: String? = nil) {
            self.amountDisplayString = amountDisplayString
            self.amountMicros = amountMicros
            self.currency = currency
            self.tier = tier
            self.userComment = userComment
        }
    }
}
