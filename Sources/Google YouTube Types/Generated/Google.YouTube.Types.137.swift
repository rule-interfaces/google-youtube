public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatFanFundingEventDetails: Hashable, Sendable, JSON.Coded {
        @Named("amountDisplayString")
        public var amountDisplayString: String?
        @Named("amountMicros")
        public var amountMicros: Coder::Coder.Text<UInt64>?
        public var currency: String?
        @Named("userComment")
        public var userComment: String?

        public init(amountDisplayString: String? = nil, amountMicros: Coder::Coder.Text<UInt64>? = nil, currency: String? = nil, userComment: String? = nil) {
            self.amountDisplayString = amountDisplayString
            self.amountMicros = amountMicros
            self.currency = currency
            self.userComment = userComment
        }
    }
}
