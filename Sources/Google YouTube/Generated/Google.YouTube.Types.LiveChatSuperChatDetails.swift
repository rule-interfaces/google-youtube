import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatSuperChatDetails: Hashable, Sendable, JSON.Coded {
        @Named("amountDisplayString")
        public var amountDisplayString: String?
        public var currency: String?
        @Named("amountMicros")
        public var amountMicros: String?
        @Named("userComment")
        public var userComment: String?
        public var tier: Int64?

        public init(amountDisplayString: String? = nil, currency: String? = nil, amountMicros: String? = nil, userComment: String? = nil, tier: Int64? = nil) {
            self.amountDisplayString = amountDisplayString
            self.currency = currency
            self.amountMicros = amountMicros
            self.userComment = userComment
            self.tier = tier
        }
    }
}
